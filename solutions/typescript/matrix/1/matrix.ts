export class Matrix {
  matrix: number[][];

  constructor(matrix: string) {
    this.matrix = matrix.split("\n").map((row) => row.split(" ").map(Number));
  }

  get rows(): unknown {
    return this.matrix;
  }

  get columns(): unknown {
    const matrix: number[][] = [];

    for (let i = 0; i < this.matrix[0].length; i++) {
      matrix.push([]);
      for (let j = 0; j < this.matrix.length; j++) {
        matrix[i].push(this.matrix[j][i]);
      }
    }

    return matrix;
  }
}
