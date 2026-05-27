*** Variables ***

${CITY_INPUT_FROM}      xpath=(//div[@class="flex flex-grow items-center"]/descendant::input)[1]
${CITY_INPUT_TO}        xpath=(//div[@class="flex flex-grow items-center"]/descendant::input)[2]
${FROM_CITY_INPUT}      xpath=//span[text()="From"]
${TO_CITY_INPUT}        xpath=//span[text()="To"]
${DROP_DOWN_OPTIONS}    xpath=(//div[@class="overflow-y-scroll absolute top-[61px] bg-white w-[375px] min-h-[150px] max-h-[450px] shadow-500 z-20 rounded-20 !animate-none no-scrollbar block Autocompleter_animate__zqRDe"]/descendant::div/div)[1]


${SEARCH_BUTTON}        xpath=//button[text()="Search"]