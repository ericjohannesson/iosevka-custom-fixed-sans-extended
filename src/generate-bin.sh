#!/usr/bin/bash

echo '#!/usr/bin/bash'

echo \
"
name='IosevkaCustom'

if [ \$# = 1 ]; then
  name=\"\$1\"
fi

echo \\
\"
@font-face {
  font-family:\$name;
  src:url($1/IosevkaCustom-Regular.ttf);
  font-weight:normal;
  font-style:normal;
}

@font-face {
  font-family:\$name;
  src:url($1/IosevkaCustom-Bold.ttf);
  font-weight:bold;
  font-style:normal;
}

@font-face {
  font-family:\$name;
  src:url($1/IosevkaCustom-Italic.ttf);
  font-weight:normal;
  font-style:italic;
}

@font-face {
  font-family:\$name;
  src:url($1/IosevkaCustom-BoldItalic.ttf);
  font-weight:bold;
  font-style:italic;
}
\""
