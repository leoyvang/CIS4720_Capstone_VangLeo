# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "ISL300"      # the name at the top of every page
TAGLINE = "Car tracker & Meet log"
ICON = "car-front"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Leo Vang"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = ""                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "Meet"
ITEMS = "Meets"

BROWSE_TITLE = "All Meets"
BROWSE_INTRO = "Every meet, in order. Click one to see its details."

DETAIL_RELATED_TITLE = "Related rows"
DETAIL_RELATED_EMPTY = "Nothing related to this one yet."

SEARCH_HINT = "Search by name"

REPORT_TITLE = "Summary"
REPORT_INTRO = "Breakdown of car meets by host along with total and average entry fees."

ADD_TITLE = "Add a meet"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "location", "label": "Location", "type": "text", "required": True},
    {"name": "meet_date", "label": "Meet Date", "type": "date", "required": True},
    {"name": "entry_fee", "label": "Entry Fee ($)", "type": "number"},
    {"name": "host_id", "label": "Host", "type": "select", "options": "queries/add_options.sql", "required": True},
    ]
