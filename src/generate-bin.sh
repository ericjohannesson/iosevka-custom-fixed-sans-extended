#!/usr/bin/bash

echo '#!/usr/bin/bash'

echo \
"
echo \\
\"
@font-face {
  font-family:IosevkaCustom;
  src:url($1/IosevkaCustom-Regular.ttf);
  font-weight:normal;
  font-style:normal;
}

@font-face {
  font-family:IosevkaCustom;
  src:url($1/IosevkaCustom-Bold.ttf);
  font-weight:bold;
  font-style:normal;
}

@font-face {
  font-family:IosevkaCustom;
  src:url($1/IosevkaCustom-Italic.ttf);
  font-weight:normal;
  font-style:italic;
}

@font-face {
  font-family:IosevkaCustom;
  src:url($1/IosevkaCustom-BoldItalic.ttf);
  font-weight:bold;
  font-style:italic;
}
\""
