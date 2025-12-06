
{%- set apples = [
    "Fuji",
    "Gala",
    "Honeycrisp",
    "McIntosh",
    "Red Delicious"
] -%}

{% for apple in apples %}
    {% if apple != "McIntosh" %}
        - {{ apple }}
    {% else %}
        I hate {{ apple }}.
    {% endif %}
{% endfor %}