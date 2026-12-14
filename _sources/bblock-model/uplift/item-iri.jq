# The item IRI is bblocks://{itemIdentifier}, as in the postprocessor's bblocks.ttl.
if type == "object" and has("itemIdentifier") and (has("id") | not)
then .id = ("bblocks://" + .itemIdentifier)
else . end
