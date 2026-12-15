export function encode(input: string) {
  if (!input) {
    return "";
  }

  let result = "";
  let count = 1;
  let prevChar = input[0];

  for (let i = 1; i <= input.length; i++) {
    let currentChar = input[i];

    if (currentChar === prevChar) {
      count += 1;
    } else {
      if (count > 1) {
        result += `${count}${prevChar}`;
      } else {
        result += prevChar;
      }

      count = 1;
      prevChar = currentChar;
    }
  }

  return result;
}

export function decode(input: string) {
  if (!input) {
    return "";
  }

  let result = "";

  let count = 0;

  for (let i = 0; i < input.length; i++) {
    const currentChar = input[i];

    if (currentChar >= "0" && currentChar <= "9") {
      count = 10 * count + Number(currentChar);
    } else {
      if (count > 1) {
        result += currentChar.repeat(count);
      } else {
        result += currentChar;
      }
      count = 0;
    }
  }

  return result;
}

// decode(encode('zzz ZZ  zZ'))
