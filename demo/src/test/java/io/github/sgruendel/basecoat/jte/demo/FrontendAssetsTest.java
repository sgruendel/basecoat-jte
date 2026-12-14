package io.github.sgruendel.basecoat.jte.demo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class FrontendAssetsTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void kitchenSinkHasAPreviewAndSourceForEachExample() throws Exception {
        var html = mockMvc.perform(get("/"))
                .andExpect(status().isOk())
                .andReturn()
                .getResponse()
                .getContentAsString();
        assertThat(html).contains("src=\"/js/kitchen-sink.js\"", "id=\"sidebar\"", "id=\"style-picker\"");
        var ids = Pattern.compile("<section id=\"([^\"]+)\" data-example")
                .matcher(html)
                .results()
                .map(match -> match.group(1))
                .toList();
        assertThat(ids).hasSize(67).doesNotHaveDuplicates();
        assertThat(html.split("<code data-source", -1)).hasSize(ids.size() + 1);
        try (var files = Files.list(Path.of("src/main/jte/kitchenSink"))) {
            var slugs = files.map(path -> path.getFileName().toString())
                    .filter(name -> name.endsWith(".jte"))
                    .map(name -> name.replace(".jte", "")
                            .replaceAll("([A-Z])", "-$1")
                            .toLowerCase(java.util.Locale.ROOT))
                    .toList();
            assertThat(ids).containsExactlyInAnyOrderElementsOf(slugs);
        }
        for (var id : ids) {
            assertThat(html).contains("href=\"#" + id + "\"", "id=\"preview-" + id + "\"");
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"/", "/examples/admin-dashboard"})
    void directRequestsLoadCompiledAssets(String path) throws Exception {
        mockMvc.perform(get(path))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("href=\"/css/bundle.css\"")))
                .andExpect(content().string(containsString("href=\"/css/nova.css\"")))
                .andExpect(content().string(containsString("type=\"module\" src=\"/js/bundle.js\"")))
                .andExpect(content().string(not(containsString("/@vite/client"))))
                .andExpect(content().string(not(containsString("src=\"/js/app.js\""))));
    }

    @ParameterizedTest
    @ValueSource(strings = {"/", "/examples/admin-dashboard"})
    void proxiedRequestsLoadViteClientAndSourceModules(String path) throws Exception {
        mockMvc.perform(get(path).header("X-Devserver", "1"))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("type=\"module\" src=\"/@vite/client\"")))
                .andExpect(content().string(containsString("href=\"/css/app.css\"")))
                .andExpect(content().string(containsString("href=\"/css/styles/nova.css\"")))
                .andExpect(content().string(containsString("type=\"module\" src=\"/js/app.js\"")))
                .andExpect(content().string(not(containsString("href=\"/css/bundle.css\""))))
                .andExpect(content().string(not(containsString("src=\"/js/bundle.js\""))));
    }
}
