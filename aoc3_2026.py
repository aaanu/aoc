from itertools import combinations

with open("/Users/anuradhagulati/Downloads/input-2.txt", "r") as f:
    grid = [list(line.strip()) for line in f]

# grid = """#######
# #######
# #######
# #######
# #######
# #######
# #######""".splitlines()

number_of_rows = len(grid)
number_of_cols = len(grid[0])
total_number_of_squares = 0

for row_index, row in enumerate(grid):
    possible_top_left_corners = []
    for col_index, col in enumerate(row):
        if col == "#":
            possible_top_left_corners.append(col_index)
    top_corner_pairs = []
    for i in range(len(possible_top_left_corners)):
        for j in possible_top_left_corners[i+1:]:
            top_corner_pairs.append((possible_top_left_corners[i], j))
    for pair in top_corner_pairs:
        top_left_col = pair[0]
        top_right_col = pair[1]
        side_length = top_right_col - top_left_col
        if row_index+side_length < number_of_rows:
            if grid[row_index+side_length][top_left_col] == "#" and grid[row_index+side_length][top_right_col] == "#":
                total_number_of_squares += 1

print(f"total number of squares part 1 {total_number_of_squares}")

hash_positions = set()
found_squares = set()

for row_index, row in enumerate(grid):
    for col_index, col in enumerate(row):
        if col == "#":
            hash_positions.add((row_index, col_index))


for point_a, point_b in combinations(hash_positions, 2):
    top_row, top_col = point_a
    left_row, left_col = point_b
    row_distance = left_row - top_row
    col_distance = left_col - top_col
    right_corner = (top_row - col_distance, top_col + row_distance)
    bottom_corner = (left_row - col_distance, left_col + row_distance)
    if right_corner in hash_positions and bottom_corner in hash_positions:
        square = frozenset([
            point_a,
            point_b,
            right_corner,
            bottom_corner
        ])
        found_squares.add(square)
    right_corner = (top_row + col_distance, top_col - row_distance)
    bottom_corner = (left_row + col_distance, left_col - row_distance)
    if right_corner in hash_positions and bottom_corner in hash_positions:
        square = frozenset([
            point_a,
            point_b,
            right_corner,
            bottom_corner
        ])
        found_squares.add(square)

print(f"total number of squares part 2 {len(found_squares)}")