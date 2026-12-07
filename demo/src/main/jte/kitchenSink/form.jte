<section id="form" class="w-full scroll-mt-16 rounded-lg border">
    <header class="border-b px-4 py-3">
        <h2 class="text-sm font-medium">Form</h2>
    </header>
    <div class="p-4">
        <form class="grid w-full max-w-sm gap-6" onsubmit="event.preventDefault()">
            <div role="group" class="field">
                <label for="demo-form-text">Username</label>
                <input
                    type="text"
                    id="demo-form-text"
                    placeholder="hunvreus"
                    aria-describedby="demo-form-text-description"
                />
                <p id="demo-form-text-description">This is your public display name.</p>
            </div>

            <div role="group" class="field">
                <label for="demo-form-select">Email</label>
                <select id="demo-form-select" aria-describedby="demo-form-select-description">
                    <option value="bob@example.com">m@example.com</option>
                    <option value="alice@example.com">m@google.com</option>
                    <option value="john@example.com">m@support.com</option>
                </select>
                <p id="demo-form-select-description">You can manage email addresses in your email settings.</p>
            </div>

            <div role="group" class="field">
                <label for="demo-form-textarea">Bio</label>
                <textarea
                    id="demo-form-textarea"
                    placeholder="I like to..."
                    rows="3"
                    aria-describedby="demo-form-textarea-description"
                ></textarea>
                <p id="demo-form-textarea-description">You can mention other users and organizations.</p>
            </div>

            <fieldset class="fieldset">
                <legend data-variant="label">Notify me about...</legend>
                <div role="radiogroup" aria-label="Notifications">
                    <div role="group" class="field" data-orientation="horizontal">
                        <input type="radio" id="demo-form-radio-all" name="demo-form-radio" value="all" checked />
                        <label for="demo-form-radio-all" class="font-normal">All new messages</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input type="radio" id="demo-form-radio-direct" name="demo-form-radio" value="direct" />
                        <label for="demo-form-radio-direct" class="font-normal">Direct messages and mentions</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input type="radio" id="demo-form-radio-nothing" name="demo-form-radio" value="nothing" />
                        <label for="demo-form-radio-nothing" class="font-normal">Nothing</label>
                    </div>
                </div>
            </fieldset>

            <label>
                <span class="field" data-orientation="horizontal">
                    <input
                        type="checkbox"
                        id="demo-form-checkbox"
                        aria-labelledby="demo-form-checkbox-label"
                        aria-describedby="demo-form-checkbox-description"
                    />
                    <span>
                        <strong id="demo-form-checkbox-label">Use different settings for my mobile devices</strong>
                        <span id="demo-form-checkbox-description">
                            You can manage your mobile notifications in the mobile settings page.
                        </span>
                    </span>
                </span>
            </label>

            <fieldset class="fieldset">
                <legend data-variant="label">Sidebar</legend>
                <p>Select the items you want to display in the sidebar.</p>
                <div role="group" aria-label="Sidebar items">
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="checkbox"
                            id="demo-form-sidebar-recents"
                            name="demo-form-sidebar"
                            value="recents"
                            checked
                        />
                        <label for="demo-form-sidebar-recents" class="font-normal">Recents</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="checkbox"
                            id="demo-form-sidebar-home"
                            name="demo-form-sidebar"
                            value="home"
                            checked
                        />
                        <label for="demo-form-sidebar-home" class="font-normal">Home</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="checkbox"
                            id="demo-form-sidebar-applications"
                            name="demo-form-sidebar"
                            value="applications"
                        />
                        <label for="demo-form-sidebar-applications" class="font-normal">Applications</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="checkbox"
                            id="demo-form-sidebar-desktop"
                            name="demo-form-sidebar"
                            value="desktop"
                        />
                        <label for="demo-form-sidebar-desktop" class="font-normal">Desktop</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="checkbox"
                            id="demo-form-sidebar-downloads"
                            name="demo-form-sidebar"
                            value="downloads"
                        />
                        <label for="demo-form-sidebar-downloads" class="font-normal">Downloads</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="checkbox"
                            id="demo-form-sidebar-documents"
                            name="demo-form-sidebar"
                            value="documents"
                        />
                        <label for="demo-form-sidebar-documents" class="font-normal">Documents</label>
                    </div>
                </div>
            </fieldset>

            <div role="group" class="field">
                <label for="demo-form-date">Date of birth</label>
                <input type="date" id="demo-form-date" aria-describedby="demo-form-date-description" />
                <p id="demo-form-date-description">Your date of birth is used to calculate your age.</p>
            </div>

            <fieldset class="fieldset">
                <legend>Email Notifications</legend>
                <div role="group" class="grid gap-3" aria-label="Email notifications">
                    <label>
                        <span class="field" data-orientation="horizontal">
                            <span>
                                <strong id="demo-form-switch-label">Marketing emails</strong>
                                <span id="demo-form-switch-description"
                                    >Receive emails about new products, features, and more.</span
                                >
                            </span>
                            <input
                                type="checkbox"
                                id="demo-form-switch"
                                role="switch"
                                aria-labelledby="demo-form-switch-label"
                                aria-describedby="demo-form-switch-description"
                            />
                        </span>
                    </label>
                    <label>
                        <span class="field" data-orientation="horizontal" data-disabled="true">
                            <span>
                                <strong id="demo-form-switch-disabled-label">Security emails</strong>
                                <span id="demo-form-switch-disabled-description"
                                    >Receive emails about your account security.</span
                                >
                            </span>
                            <input
                                type="checkbox"
                                id="demo-form-switch-disabled"
                                role="switch"
                                aria-labelledby="demo-form-switch-disabled-label"
                                aria-describedby="demo-form-switch-disabled-description"
                                disabled
                            />
                        </span>
                    </label>
                </div>
            </fieldset>

            <button type="submit" class="btn">Submit</button>
        </form>
    </div>
</section>
