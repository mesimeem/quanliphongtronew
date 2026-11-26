<!-- Bìa Word giữ định dạng trường từ báo cáo tham chiếu. -->

# MỞ ĐẦU

Hoạt động kinh doanh phòng trọ gồm nhiều công việc liên quan chặt chẽ: giới thiệu phòng, tiếp nhận khách, lập hợp đồng, ghi chỉ số điện nước, thu tiền và giải quyết các yêu cầu trong thời gian thuê. Khi quản lý bằng sổ hoặc nhiều bảng tính rời rạc, người vận hành phải đối chiếu dữ liệu nhiều lần; thay đổi trạng thái phòng hoặc công nợ dễ không được cập nhật đồng thời.

Đề tài xây dựng website quản lý phòng trọ hướng tới việc tập trung dữ liệu cho một đơn vị có nhiều chi nhánh. Hệ thống cung cấp khu quản trị cho người vận hành, trang tìm phòng cho khách và cổng thông tin cho người thuê. Các nghiệp vụ được nối từ yêu cầu thuê đến hợp đồng, hóa đơn, thanh toán và quyết toán trả phòng, giúp theo dõi cả quá trình sử dụng dịch vụ.

Báo cáo trình bày bài toán và yêu cầu ở Chương 1; phân tích tác nhân, dữ liệu và quy trình theo từng nhóm chức năng ở Chương 2; mô tả cách xây dựng, giao diện và kế hoạch kiểm thử ở Chương 3. Trọng tâm là tính nhất quán giữa trạng thái thuê, tiền cọc, số phải thu và lịch sử giao dịch.

# CHƯƠNG 1 GIỚI THIỆU BÀI TOÁN QUẢN LÝ PHÒNG TRỌ

## 1.1. Mô tả tổng quan bài toán

Đối tượng quản lý là các chi nhánh phòng trọ thuộc cùng một đơn vị vận hành. Mỗi chi nhánh có nhiều phòng với mức giá, diện tích và sức chứa khác nhau. Khách có thể tìm phòng trực tuyến, gửi yêu cầu thuê và hoàn tất thủ tục sau khi quản trị viên duyệt. Người quản lý cần biết phòng nào còn trống, đang được giữ, đã cho thuê hoặc đang bảo trì trước khi tiếp nhận thêm khách.

Dữ liệu tiền thuê gắn với hợp đồng cụ thể, trong khi mỗi kỳ có thể phát sinh thêm điện nước, dịch vụ và điều chỉnh. Thanh toán có thể thực hiện nhiều lần; số tiền đã thu phải được lưu thành giao dịch và đối chiếu với hóa đơn. Khi khách chuyển hoặc trả phòng, hệ thống cần bảo toàn hợp đồng cũ, xác định cọc thực tế và xử lý công nợ chưa thanh toán.

## 1.2. Tìm hiểu nghiệp vụ quản lý phòng trọ

### 1.2.1. Thông tin chi nhánh và phòng

Thông tin chi nhánh gồm tên, địa chỉ, liên hệ, mô tả và trạng thái hoạt động. Phòng thuộc chi nhánh, có tên hoặc số phòng, tầng, loại, diện tích, giá niêm yết và số người tối đa. Danh mục công khai chỉ đưa phòng còn trống thuộc chi nhánh hoạt động vào tập phòng có thể đặt thuê.

### 1.2.2. Thông tin khách hàng và khách thuê

Khách hàng là người có tài khoản để gửi yêu cầu thuê. Khách thuê có hồ sơ nhân thân và liên kết hợp đồng. Khi duyệt yêu cầu, hệ thống dùng tài khoản đang có để tạo hồ sơ thuê, tránh bắt khách lập lại tài khoản. Người thuê phải xem đúng các tài liệu của mình, đặc biệt với giấy tờ và chữ ký.

### 1.2.3. Tiếp nhận yêu cầu và ký hợp đồng

Yêu cầu ban đầu chưa đồng nghĩa phòng đã được thuê. Sau khi quản trị viên duyệt, phòng được giữ và hợp đồng ở dạng bản nháp. Khách tải giấy tờ, ký xác nhận và nộp cọc trong thời gian cho phép. Điều kiện kích hoạt được kiểm tra ở hệ thống để tránh chiếm phòng bằng thao tác bỏ qua bước trên giao diện.

### 1.2.4. Lập hóa đơn và theo dõi công nợ

Mỗi hóa đơn lưu cơ sở tính phí của kỳ và gắn với một hợp đồng. Chỉ số mới phải không nhỏ hơn chỉ số cũ, số liệu kỳ đầu phải được kiểm tra trước khi lập. Tổng tiền phải thu, tổng đã thu, số đã hoàn và số còn nợ là các đại lượng khác nhau; không thay thế lịch sử giao dịch bằng việc sửa trực tiếp tổng đã thanh toán.

### 1.2.5. Thu tiền và xử lý cọc

Liên kết thanh toán được tạo theo số dư thực tế và có mã đơn riêng. Giao dịch đã xác minh được lưu một lần theo mã tham chiếu. Khoản tiền đến sau khi yêu cầu thuê hết hạn phải tiếp tục được ghi nhận để đối soát, nhưng không được tự khôi phục việc thuê. Cọc chuyển giữa hai hợp đồng là luân chuyển nội bộ, không phải tiền mới nhận.

### 1.2.6. Sự cố và thông báo

Người thuê gửi sự cố dựa trên hợp đồng đang hoạt động, theo dõi phản hồi và tiến độ. Quản trị viên thông báo thông tin chung hoặc theo chi nhánh. Nhắc hóa đơn và hợp đồng cần có lịch sử gửi để cùng một sự kiện không tạo nhiều thông báo ngoài chu kỳ mong muốn.

### 1.2.7. Trả phòng và báo cáo vận hành

Quyết toán xác định các khoản nợ, phí cuối kỳ, cọc dùng bù nợ và số phải hoàn. Sau khi kết thúc thuê, lịch sử hóa đơn vẫn cần được giữ để thu phần còn thiếu và tra cứu. Báo cáo vận hành dùng dữ liệu phòng, hợp đồng và giao dịch để cung cấp các chỉ tiêu có nguồn và cách tính rõ ràng.

## 1.3. Các cách tổ chức quản lý liên quan

Quản lý bằng sổ ghi chép phù hợp với việc tiếp nhận thông tin đơn giản nhưng phải tra cứu và cộng tiền thủ công. Bảng tính điện tử hỗ trợ công thức và lọc dữ liệu, song người quản lý vẫn cần duy trì liên kết giữa phòng, hợp đồng và từng lần thu. Website quản lý tập trung đưa dữ liệu và kiểm tra nghiệp vụ về một hệ thống, đồng thời cho phép người thuê tự xem nội dung được cấp quyền.

**Bảng 1. Các cách tổ chức quản lý liên quan**

| Tiêu chí | Sổ ghi chép | Bảng tính điện tử | Website đề tài |
| --- | --- | --- | --- |
| Liên kết dữ liệu | Tra cứu thủ công | Theo quy ước và công thức | Liên kết phòng, khách thuê, hợp đồng và hóa đơn |
| Cập nhật trạng thái | Người quản lý tự ghi | Người dùng sửa từng bảng | Đồng bộ trong luồng nghiệp vụ |
| Tra cứu của người thuê | Phải liên hệ quản lý | Phải chia sẻ tệp phù hợp | Truy cập tài khoản cá nhân |
| Lịch sử thu và hoàn | Ghi phiếu và đối chiếu | Phụ thuộc cấu trúc tệp | Phiếu thu và hồ sơ đối soát riêng |

## 1.4. Yêu cầu đối với hệ thống

### 1.4.1. Yêu cầu chức năng

**Bảng 2. Yêu cầu chức năng**

| Mã | Nhóm yêu cầu | Kết quả cần cung cấp |
| --- | --- | --- |
| YC-01 | Quản lý chi nhánh | Chi nhánh là đơn vị tổ chức các phòng theo địa điểm trong cùng một đơn vị vận hành. |
| YC-02 | Quản lý phòng và loại phòng | Lưu thông tin phòng, loại phòng, giá thuê, sức chứa và tình trạng cho thuê. |
| YC-03 | Quản lý khách thuê | Lưu và tra cứu thông tin liên hệ, giấy tờ và lịch sử thuê của khách. |
| YC-04 | Tra cứu phòng và đặt thuê trực tuyến | Khách truy cập có thể xem phòng trống, lọc theo chi nhánh, ngân sách, sức chứa và thứ tự sắp xếp. |
| YC-05 | Quản lý hợp đồng và ký xác nhận | Hợp đồng liên kết người thuê với phòng và lưu giá thuê, tiền cọc, thời hạn, số người ở cùng trạng thái thực hiện. |
| YC-06 | Lập hóa đơn và tính điện nước | Hóa đơn ghi nhận nghĩa vụ thanh toán của một hợp đồng. |
| YC-07 | Thu tiền và đối soát thanh toán | Một hóa đơn có thể có nhiều khoản thu. |
| YC-08 | Quyết toán trả phòng và hoàn cọc | Quyết toán tập hợp công nợ còn lại, tiền phòng cuối kỳ, điện nước chốt, hư hỏng và phụ phí khi người thuê trả phòng. |
| YC-09 | Quản lý báo cáo sự cố | Báo cáo sự cố kết nối yêu cầu hỗ trợ của người thuê với công việc xử lý của người quản lý. |
| YC-10 | Quản lý thông báo và nhắc hạn | Thông báo chung lưu nội dung áp dụng toàn hệ thống hoặc một chi nhánh; thông báo cá nhân ghi nhận các sự kiện như hóa đơn, sự cố và đặt phòng. |
| YC-11 | Cài đặt hệ thống | Cài đặt hệ thống tập trung thông tin nhận diện trang, thông tin liên hệ, tham số tài chính, lựa chọn thông báo và tài khoản quản trị. |
| YC-12 | Tổng quan và báo cáo thu chi | Bảng điều khiển tập hợp số chi nhánh, phòng, phòng đang thuê, khách, công nợ và công việc cần xử lý. |
| YC-13 | Đăng ký đăng nhập và phân quyền | Cho phép đăng ký, đăng nhập và sử dụng chức năng phù hợp với từng nhóm người dùng. |

### 1.4.2. Yêu cầu phi chức năng

Tính đúng đắn được ưu tiên ở công thức tiền, chuyển trạng thái và giới hạn truy cập. Khi một công việc thay đổi nhiều thông tin liên quan, hệ thống cần lưu đầy đủ các thay đổi hợp lệ và kiểm tra thông tin trước khi xử lý. Tài liệu nhân thân, chữ ký và chứng từ cần nằm trong vùng riêng, chỉ trả qua đường dẫn có kiểm tra quyền.

Giao diện cần dùng được trên máy tính và thiết bị có màn hình nhỏ, thể hiện trạng thái và phản hồi lỗi rõ ràng. Danh sách dài cần phân trang và bộ lọc phù hợp. Khả năng đáp ứng tải, thời gian phản hồi và chất lượng hiển thị đa thiết bị phải được đo trong môi trường kiểm thử trước khi kết luận; báo cáo không đặt số liệu đạt khi chưa có phép đo.

### 1.4.3. Phạm vi của đề tài

Đề tài quản lý các chi nhánh của một đơn vị vận hành, với ba nhóm người dùng chính là quản trị viên, khách hàng và người thuê. Phạm vi chưa bao gồm sàn giao dịch dành cho nhiều chủ nhà độc lập, kế toán tổng hợp, chữ ký số được chứng thực, tự động chuyển tiền hoàn qua ngân hàng hoặc quản lý đội ngũ kỹ thuật viên riêng. Những nội dung này có thể được xem xét ở hướng phát triển.

# CHƯƠNG 2 PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG QUẢN LÝ PHÒNG TRỌ

## 2.1. Phân tích yêu cầu và xác định các tác nhân

### 2.1.1. Các tác nhân và phạm vi tương tác

**Bảng 3. Các tác nhân và phạm vi tương tác**

| Tác nhân | Nhiệm vụ | Giới hạn dữ liệu |
| --- | --- | --- |
| Khách truy cập | Tìm phòng, xem chi tiết, đăng ký | Phòng trong danh mục công khai |
| Khách hàng | Gửi và theo dõi yêu cầu thuê | Yêu cầu của chính tài khoản |
| Người thuê | Hoàn tất thủ tục, xem hợp đồng và hóa đơn, gửi sự cố | Dữ liệu thuê được liên kết với chính mình |
| Quản trị viên | Quản lý chi nhánh, phòng, thuê, tài chính và hỗ trợ | Khu vực quản trị của đơn vị vận hành |
| PayOS | Cung cấp trang thanh toán và gửi thông báo xác nhận thanh toán | Trao đổi theo mã đơn và dữ liệu có chữ ký |

Các mã YC và KT dùng để liên kết yêu cầu với nội dung kiểm thử trong báo cáo. Công việc gửi nhắc hạn và kiểm tra quá hạn được hệ thống thực hiện định kỳ, không phải một nhóm người dùng riêng.

![Biểu đồ ca sử dụng tổng quát của hệ thống](docs/bao-cao/hinh/usecase-tongquat.png)

*Hình 1. Biểu đồ ca sử dụng tổng quát của hệ thống*

### 2.1.2. Mô hình dữ liệu tổng quát

Mỗi chi nhánh có nhiều phòng. Mỗi phòng lưu lịch sử các hợp đồng, còn mỗi hợp đồng thuộc về một khách thuê. Hợp đồng có thể phát sinh nhiều hóa đơn; một hóa đơn có thể được thanh toán qua nhiều lần thu. Mỗi hợp đồng chỉ có một biên bản quyết toán và mỗi phiếu thu chỉ có một hồ sơ đối soát. Dữ liệu hiện liên kết tài khoản với hồ sơ khách thuê nhưng chưa có ràng buộc ngăn một tài khoản gắn với nhiều hồ sơ.

![Các quan hệ chính của dữ liệu thuê phòng](docs/bao-cao/hinh/quanhe-dulieu.png)

*Hình 2. Các quan hệ chính của dữ liệu thuê phòng*

Các bảng dưới đây trình bày cấu trúc dữ liệu đã được thiết kế cho hệ thống, gồm những bổ sung đến tháng 11 năm 2026. Cấu trúc này cần được đối chiếu với cơ sở dữ liệu đang sử dụng khi triển khai. PK là khóa chính, FK là khóa liên kết giữa các bảng, UQ là ràng buộc không trùng lặp. Hai tên trường ngăn bằng dấu gạch chéo là hai cột riêng có cùng kiểu dữ liệu và cùng điều kiện cho phép để trống.

Phần lớn các bảng đều lưu thời điểm tạo và cập nhật thông tin. Bảng lịch sử xử lý yêu cầu thuê chỉ lưu thời điểm ghi nhận; bảng lịch sử nhắc hạn lưu thời điểm gửi. Các cột thời gian chung không được lặp lại trong từng bảng dưới đây để thuận tiện tra cứu.

## 2.2. Quản lý chi nhánh

### 2.2.1. Giới thiệu chức năng

Chi nhánh là đơn vị tổ chức các phòng theo địa điểm trong cùng một đơn vị vận hành. Chức năng quản lý chi nhánh lưu tên, địa chỉ, số điện thoại, mô tả và trạng thái hoạt động, đồng thời hiển thị số phòng liên quan. Việc ngừng hoạt động một chi nhánh ảnh hưởng đến khả năng hiển thị và đặt thuê phòng trên trang công khai.

### 2.2.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quản lý chi nhánh](docs/bao-cao/hinh/usecase-chinhanh.png)

*Hình 3. Biểu đồ ca sử dụng quản lý chi nhánh*

### 2.2.3. Thiết kế cơ sở dữ liệu

**Bảng 4. Cấu trúc bảng houses**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã chi nhánh |
| name | varchar(255) | Không |  |  | Tên chi nhánh |
| address | varchar(255) | Không |  |  | Địa chỉ |
| description | text | Có |  | NULL | Mô tả |
| phone | varchar(255) | Có |  | NULL | Liên hệ |
| is_active | boolean | Không |  | 1 | Đang hoạt động |

### 2.2.4. Quy trình nghiệp vụ

**a) Thêm chi nhánh**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Thiết lập địa điểm quản lý mới. |
| Các bước thực hiện | 1. Mở mục Chi nhánh và chọn thêm mới.<br>2. Nhập tên, địa chỉ, thông tin liên hệ và trạng thái hoạt động.<br>3. Hệ thống kiểm tra tên và địa chỉ bắt buộc, giới hạn độ dài các trường.<br>4. Lưu bản ghi và chuyển về danh sách có thông báo kết quả. |
| Tham chiếu | Danh sách chi nhánh |

**b) Cập nhật chi nhánh**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Điều chỉnh thông tin địa điểm và khả năng tiếp nhận khách. |
| Các bước thực hiện | 1. Chọn chi nhánh cần sửa.<br>2. Cập nhật thông tin và lựa chọn trạng thái hoạt động.<br>3. Gửi biểu mẫu để kiểm tra dữ liệu và lưu thay đổi.<br>4. Phòng thuộc chi nhánh ngừng hoạt động không xuất hiện trong danh sách phòng được phép đặt thuê. |
| Tham chiếu | Danh sách chi nhánh |

Danh sách hiển thị 10 chi nhánh trên mỗi trang, kèm số phòng của từng chi nhánh. Khi đã phát sinh lịch sử thuê, việc xóa chi nhánh có thể bị từ chối để bảo vệ dữ liệu liên quan; giao diện cần thông báo rõ lý do. Ngừng hoạt động chi nhánh không đồng nghĩa với việc chấm dứt các hợp đồng đang có.

### 2.2.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quản lý chi nhánh](docs/bao-cao/hinh/tuan-tu-chinhanh.png)

*Hình 4. Biểu đồ tuần tự quản lý chi nhánh*

### 2.2.6. Thiết kế giao diện

Màn hình danh sách thể hiện tên chi nhánh, địa chỉ, số phòng và trạng thái hoạt động; các thao tác thêm, sửa và xóa được đặt theo từng bản ghi. Biểu mẫu thêm và sửa sử dụng chung nhóm thông tin cơ bản. Khi cập nhật trạng thái, người quản trị cần nhận biết tác động đến danh mục phòng công khai.

## 2.3. Quản lý phòng và loại phòng

### 2.3.1. Giới thiệu chức năng

Phòng là đối tượng được giới thiệu cho khách và liên kết với hợp đồng thuê. Hệ thống quản lý chi nhánh, loại phòng, tầng, giá niêm yết, diện tích, sức chứa và ảnh phòng. Loại phòng giúp phân nhóm khi nhập thông tin; hiện chưa có màn hình riêng để thêm, sửa hoặc xóa loại phòng.

### 2.3.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quản lý phòng và loại phòng](docs/bao-cao/hinh/usecase-phong.png)

*Hình 5. Biểu đồ ca sử dụng quản lý phòng và loại phòng*

### 2.3.3. Thiết kế cơ sở dữ liệu

**Bảng 5. Cấu trúc bảng rooms**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã phòng |
| house_id | bigint unsigned | Không | FK |  | Chi nhánh |
| room_type_id | bigint unsigned | Có | FK | NULL | Loại phòng |
| name | varchar(255) | Không |  |  | Tên phòng |
| floor | smallint unsigned | Không |  | 1 | Tầng |
| price | decimal(12,0) | Không |  |  | Giá niêm yết VNĐ |
| area | decimal(8,2) | Có |  | NULL | Diện tích m² |
| max_occupants | tinyint unsigned | Không |  | 4 | Sức chứa |
| status | enum | Không |  | available | available, reserved, rented, maintenance |
| description | text | Có |  | NULL | Mô tả |
| image_path | varchar(255) | Có |  | NULL | Ảnh đại diện |
| images | json | Có |  | NULL | Danh sách ảnh |

**Bảng 6. Cấu trúc bảng room_types**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã loại phòng |
| name | varchar(255) | Không |  |  | Tên loại |
| default_price | decimal(12,0) | Không |  | 0 | Giá tham khảo |
| description | text | Có |  | NULL | Mô tả |

**Bảng 7. Cấu trúc bảng services**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã dịch vụ |
| name | varchar(255) | Không |  |  | Tên dịch vụ |
| price | decimal(12,0) | Không |  |  | Đơn giá |
| unit | varchar(255) | Không |  | tháng | Đơn vị |
| type | enum | Không |  | fixed | electricity, water, fixed, other |
| is_active | boolean | Không |  | 1 | Đang áp dụng |
| description | text | Có |  | NULL | Mô tả |

**Bảng 8. Cấu trúc bảng room_services**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã liên kết |
| room_id | bigint unsigned | Không | FK, UQ ghép |  | Phòng |
| service_id | bigint unsigned | Không | FK, UQ ghép |  | Dịch vụ |
| custom_price | decimal(12,0) | Có |  | NULL | Giá riêng của phòng |
| is_active | boolean | Không |  | 1 | Liên kết hoạt động |

### 2.3.4. Quy trình nghiệp vụ

**a) Thêm phòng**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Bổ sung phòng có thể khai thác trong một chi nhánh. |
| Các bước thực hiện | 1. Mở biểu mẫu thêm phòng và chọn chi nhánh, loại phòng nếu có.<br>2. Nhập tên, tầng, giá, diện tích và sức chứa.<br>3. Chọn ảnh phòng; mỗi ảnh được kiểm tra định dạng ảnh và giới hạn 2 MB.<br>4. Hệ thống lưu ảnh trên vùng công khai, lưu thông tin phòng và trả về danh sách. |
| Tham chiếu | Thông tin phòng, loại phòng và dịch vụ |

**b) Cập nhật phòng**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Điều chỉnh thông tin mà vẫn duy trì trạng thái thuê nhất quán. |
| Các bước thực hiện | 1. Chọn phòng cần sửa và thay đổi thông tin.<br>2. Hệ thống kiểm tra sức chứa không thấp hơn số người trong hợp đồng đang có hiệu lực hoặc bản nháp liên quan.<br>3. Hệ thống kiểm soát việc cập nhật phòng để tránh thay đổi trùng lặp.<br>4. Tính lại trạng thái theo hợp đồng để phòng đang được giữ chỗ không bị mở thuê do sửa mô tả. |
| Tham chiếu | Thông tin phòng, loại phòng và dịch vụ |

Phòng có bốn trạng thái: còn trống, đang giữ chỗ, đang cho thuê và đang bảo trì. Giá trên thông tin phòng là giá niêm yết; giá trong hợp đồng là giá được áp dụng cho lần thuê đó. Mỗi phòng có thể sử dụng các dịch vụ với mức giá riêng và được bật hoặc tắt theo nhu cầu. Hiện chưa có màn hình quản lý dịch vụ riêng để thêm, sửa và xóa.

### 2.3.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quản lý phòng và loại phòng](docs/bao-cao/hinh/tuan-tu-phong.png)

*Hình 6. Biểu đồ tuần tự quản lý phòng và loại phòng*

### 2.3.6. Thiết kế giao diện

Danh sách phòng có bộ lọc theo chi nhánh và trạng thái, phân trang 15 bản ghi. Các thẻ phòng hoặc hàng dữ liệu thể hiện ảnh đại diện, số phòng, chi nhánh, diện tích, giá thuê và trạng thái. Trang chi tiết tập hợp lịch sử hợp đồng và dịch vụ gắn với phòng, giúp người quản trị kiểm tra trước khi chỉnh sửa.

## 2.4. Quản lý khách thuê

### 2.4.1. Giới thiệu chức năng

Hồ sơ khách thuê được lưu riêng với tài khoản đăng nhập. Tài khoản chứa họ tên, email và thông tin đăng nhập; hồ sơ khách thuê chứa thông tin nhân thân, liên hệ và giấy tờ. Nhờ đó, người thuê có thể tiếp tục theo dõi lịch sử hợp đồng, hóa đơn và sự cố trong suốt quá trình thuê.

### 2.4.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quản lý khách thuê](docs/bao-cao/hinh/usecase-khachthue.png)

*Hình 7. Biểu đồ ca sử dụng quản lý khách thuê*

### 2.4.3. Thiết kế cơ sở dữ liệu

**Bảng 9. Cấu trúc bảng users**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã tài khoản |
| name | varchar(255) | Không |  |  | Họ tên |
| email | varchar(255) | Không | UQ |  | Email |
| email_verified_at | timestamp | Có |  | NULL | Mốc xác minh |
| password | varchar(255) | Không |  |  | Mật khẩu đã băm |
| remember_token | varchar(100) | Có |  | NULL | Token ghi nhớ |
| phone | varchar(15) | Có |  | NULL | Điện thoại |

**Bảng 10. Cấu trúc bảng tenants**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã khách thuê |
| user_id | bigint unsigned | Không | FK |  | Tài khoản |
| cccd | varchar(20) | Có | UQ | NULL | Số định danh |
| phone | varchar(15) | Có |  | NULL | Điện thoại |
| address | text | Có |  | NULL | Địa chỉ |
| hometown | varchar(255) | Có |  | NULL | Quê quán |
| birthday | date | Có |  | NULL | Ngày sinh |
| gender | enum | Có |  | NULL | male, female, other |
| avatar_path | varchar(255) | Có |  | NULL | Ảnh đại diện |
| cccd_front_path | varchar(255) | Có |  | NULL | Giấy tờ mặt trước |
| cccd_back_path | varchar(255) | Có |  | NULL | Giấy tờ mặt sau |
| emergency_contact_name | varchar(255) | Có |  | NULL | Người liên hệ |
| emergency_contact_phone | varchar(15) | Có |  | NULL | Điện thoại khẩn cấp |

### 2.4.4. Quy trình nghiệp vụ

**a) Tạo khách thuê trực tiếp**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Cấp tài khoản và hồ sơ cho khách được tiếp nhận tại cơ sở. |
| Các bước thực hiện | 1. Quản trị viên nhập họ tên, email và thông tin nhân thân.<br>2. Hệ thống kiểm tra email duy nhất và số CCCD duy nhất nếu được nhập.<br>3. Tạo tài khoản và hồ sơ, đồng thời cấp quyền sử dụng cho người thuê.<br>4. Trả về danh sách khách thuê; việc đổi mật khẩu cấp ban đầu cần được thực hiện trong quy trình bàn giao tài khoản. |
| Tham chiếu | Tài khoản và hồ sơ khách thuê |

**b) Tra cứu và sửa hồ sơ**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Tìm đúng người thuê và cập nhật thông tin liên hệ. |
| Các bước thực hiện | 1. Nhập từ khóa họ tên, email, điện thoại hoặc CCCD.<br>2. Hệ thống tìm trên toàn bộ tập dữ liệu rồi phân trang kết quả.<br>3. Mở hồ sơ cần sửa và cập nhật thông tin.<br>4. Kiểm tra thông tin không bị trùng trước khi ghi dữ liệu. |
| Tham chiếu | Tài khoản và hồ sơ khách thuê |

Từ khóa tìm kiếm được giới hạn 100 ký tự. Không đưa ảnh CCCD vào thư mục lưu trữ công khai. Hồ sơ có hợp đồng phát sinh cần giữ lịch sử; mối liên kết với hợp đồng giúp bảo vệ dữ liệu thuê khi có yêu cầu xóa tài khoản liên quan. Cần tiếp tục kiểm thử phản hồi giao diện của các thao tác xóa bị cơ sở dữ liệu từ chối.

### 2.4.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quản lý khách thuê](docs/bao-cao/hinh/tuan-tu-khachthue.png)

*Hình 8. Biểu đồ tuần tự quản lý khách thuê*

### 2.4.6. Thiết kế giao diện

Màn hình khách thuê hiển thị thông tin tài khoản và liên hệ, có ô tìm kiếm phía trên danh sách. Bộ lọc được thực hiện ở hệ thống nên vẫn tìm được khách ngoài trang hiện tại. Biểu mẫu tạo và sửa gồm tên, email, CCCD, điện thoại, địa chỉ, quê quán, ngày sinh và giới tính; không hiển thị mật khẩu đã băm.

## 2.5. Tra cứu phòng và đặt thuê trực tuyến

### 2.5.1. Giới thiệu chức năng

Khách truy cập có thể xem phòng trống, lọc theo chi nhánh, ngân sách, sức chứa và thứ tự sắp xếp. Sau khi đăng ký tài khoản khách hàng, khách gửi yêu cầu thuê kèm thông tin liên hệ, ngày chuyển vào và nhu cầu lưu trú. Quản trị viên duyệt hoặc từ chối; yêu cầu được duyệt tiếp tục qua bước giấy tờ, ký xác nhận và đặt cọc.

### 2.5.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Khách hàng và quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng tra cứu phòng và đặt thuê trực tuyến](docs/bao-cao/hinh/usecase-datphong.png)

*Hình 9. Biểu đồ ca sử dụng tra cứu phòng và đặt thuê trực tuyến*

### 2.5.3. Thiết kế cơ sở dữ liệu

**Bảng 11. Cấu trúc bảng booking_requests**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã yêu cầu |
| user_id | bigint unsigned | Không | FK |  | Người gửi |
| room_id | bigint unsigned | Không | FK |  | Phòng yêu cầu |
| tenant_id | bigint unsigned | Có | FK | NULL | Hồ sơ sau duyệt |
| contract_id | bigint unsigned | Có | FK | NULL | Hợp đồng sau duyệt |
| cccd | varchar(20) | Không |  |  | Định danh kê khai |
| phone | varchar(15) | Không |  |  | Điện thoại |
| birthday | date | Có |  | NULL | Ngày sinh |
| gender | enum | Có |  | NULL | Giới tính |
| address | text | Có |  | NULL | Địa chỉ |
| hometown | varchar(255) | Có |  | NULL | Quê quán |
| desired_move_in_date | date | Không |  |  | Ngày dự kiến nhận |
| desired_occupants | tinyint unsigned | Không |  |  | Số người dự kiến |
| desired_lease_months | smallint unsigned | Không |  |  | Số tháng dự kiến |
| customer_note | text | Có |  | NULL | Ghi chú khách |
| admin_note | text | Có |  | NULL | Ghi chú quản trị |
| rejected_reason | text | Có |  | NULL | Lý do từ chối |
| deposit_amount | decimal(12,0) | Có |  | NULL | Cọc khi duyệt |
| status | enum | Không |  | pending | pending, approved, rejected, cancelled, expired |
| approved_at / rejected_at | timestamp | Có |  | NULL | Các mốc duyệt, từ chối |
| cancelled_at / expired_at | timestamp | Có |  | NULL | Các mốc hủy, hết hạn |
| deposit_paid_at | timestamp | Có |  | NULL | Mốc hoàn tất cọc |
| last_status_changed_by | bigint unsigned | Có | FK | NULL | Người đổi trạng thái |
| last_status_changed_at | timestamp | Có |  | NULL | Mốc đổi gần nhất |

**Bảng 12. Cấu trúc bảng booking_request_audits**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã nhật ký |
| booking_request_id | bigint unsigned | Không | FK |  | Yêu cầu |
| event | varchar(255) | Không |  |  | Loại sự kiện |
| actor_user_id | bigint unsigned | Có | FK | NULL | Tài khoản thao tác |
| ip_address | varchar(45) | Có |  | NULL | Địa chỉ IP |
| user_agent | varchar(255) | Có |  | NULL | Trình duyệt |
| metadata | json | Có |  | NULL | Dữ liệu sự kiện |
| created_at | timestamp | Có |  | NULL | Thời điểm ghi |

### 2.5.4. Quy trình nghiệp vụ

**a) Gửi yêu cầu thuê**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Ghi nhận nhu cầu của khách cho một phòng còn khả dụng. |
| Các bước thực hiện | 1. Khách đăng nhập và mở chi tiết phòng.<br>2. Chọn yêu cầu đặt thuê, nhập thông tin cá nhân, ngày dự kiến và số người.<br>3. Hệ thống kiểm tra phòng còn trống, chi nhánh hoạt động và dữ liệu yêu cầu hợp lệ.<br>4. Lưu yêu cầu chờ xử lý để quản trị viên xét duyệt; bước gửi yêu cầu chưa tự tạo hợp đồng đang có hiệu lực. |
| Tham chiếu | Yêu cầu thuê phòng và lịch sử xử lý |

**b) Duyệt yêu cầu**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Giữ chỗ và mở thủ tục nhận phòng. |
| Các bước thực hiện | 1. Quản trị viên mở yêu cầu chờ xử lý, xác định thời hạn thuê và mức cọc.<br>2. Hệ thống kiểm tra phòng chưa được thuê hoặc giữ cho hợp đồng khác, đồng thời kiểm soát các thao tác cập nhật để tránh duyệt trùng.<br>3. Tạo hoặc lấy hồ sơ người thuê, tạo hợp đồng bản nháp và đổi vai trò người gửi thành người thuê.<br>4. Chuyển phòng sang trạng thái đang giữ chỗ, đánh dấu yêu cầu đã duyệt, lưu lịch sử xử lý và tạo thông báo. |
| Tham chiếu | Yêu cầu thuê phòng và lịch sử xử lý |

Thời gian giữ chỗ sau khi duyệt là 48 giờ. Hệ thống tự kiểm tra yêu cầu quá hạn, hủy hợp đồng nháp chưa hoàn tất và cập nhật lại tình trạng phòng. Khách chỉ được xem, tải giấy tờ, ký và đặt cọc cho yêu cầu của mình khi đáp ứng điều kiện ở từng bước.

### 2.5.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự tra cứu phòng và đặt thuê trực tuyến](docs/bao-cao/hinh/tuan-tu-datphong.png)

*Hình 10. Biểu đồ tuần tự tra cứu phòng và đặt thuê trực tuyến*

### 2.5.6. Thiết kế giao diện

Trang công khai có bộ lọc và thẻ phòng; trang chi tiết cung cấp ảnh, giá, diện tích, sức chứa và thông tin chi nhánh. Mục Yêu cầu của tôi hiển thị trạng thái cùng bước cần hoàn tất. Sau khi được duyệt và đăng nhập lại, khách có thể tiếp tục thủ tục từ bảng điều khiển người thuê thay vì phải tìm lại đường dẫn cũ.

## 2.6. Quản lý hợp đồng và ký xác nhận

### 2.6.1. Giới thiệu chức năng

Hợp đồng liên kết người thuê với phòng và lưu giá thuê, tiền cọc, thời hạn, số người ở cùng trạng thái thực hiện. Hệ thống hỗ trợ hợp đồng được lập trực tiếp bởi quản trị viên và hợp đồng nháp sinh ra khi duyệt đặt phòng. Trong luồng trực tuyến, người thuê tải giấy tờ và vẽ chữ ký xác nhận trước khi thanh toán cọc.

### 2.6.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên và người thuê. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quản lý hợp đồng và ký xác nhận](docs/bao-cao/hinh/usecase-hopdong.png)

*Hình 11. Biểu đồ ca sử dụng quản lý hợp đồng và ký xác nhận*

### 2.6.3. Thiết kế cơ sở dữ liệu

**Bảng 13. Cấu trúc bảng contracts**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã hợp đồng |
| room_id | bigint unsigned | Không | FK |  | Phòng thuê |
| tenant_id | bigint unsigned | Không | FK |  | Người thuê |
| start_date | date | Không |  |  | Ngày bắt đầu |
| end_date | date | Không |  |  | Ngày kết thúc |
| deposit | decimal(12,0) | Không |  | 0 | Cọc theo hợp đồng |
| monthly_price | decimal(12,0) | Không |  |  | Giá thuê tháng |
| occupants | tinyint unsigned | Không |  | 1 | Số người ở |
| pdf_path | varchar(255) | Có |  | NULL | Tệp hợp đồng |
| status | enum | Không |  | active | draft, active, expired, terminated, cancelled |
| terminated_at | date | Có |  | NULL | Ngày kết thúc sớm |
| deposit_refund | decimal(12,0) | Không |  | 0 | Cọc đã hoàn |
| notes | text | Có |  | NULL | Điều khoản và ghi chú |
| signature_path | varchar(255) | Có |  | NULL | Ảnh chữ ký riêng tư |
| signed_at | timestamp | Có |  | NULL | Thời điểm ký |
| signed_ip | varchar(45) | Có |  | NULL | IP khi ký |
| signed_user_agent | varchar(255) | Có |  | NULL | Trình duyệt khi ký |
| transferred_to_contract_id | bigint unsigned | Có | FK | NULL | Hợp đồng tiếp nhận cọc |
| deposit_transferred | decimal(12,0) | Không |  | 0 | Cọc đã chuyển |

### 2.6.4. Quy trình nghiệp vụ

**a) Ký xác nhận trực tuyến**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Ghi nhận sự xác nhận của người thuê đối với hợp đồng nháp. |
| Các bước thực hiện | 1. Người thuê hoàn tất hai mặt giấy tờ theo yêu cầu.<br>2. Mở nội dung hợp đồng và vẽ chữ ký trên vùng ký.<br>3. Hệ thống kiểm tra chủ sở hữu, trạng thái và dữ liệu ảnh PNG, giới hạn kích thước ảnh 4096 × 4096 điểm ảnh.<br>4. Lưu ảnh chữ ký trong vùng riêng, thời điểm ký và nhật ký; chuyển sang bước đặt cọc. |
| Tham chiếu | Hợp đồng thuê phòng |

**b) Chuyển phòng**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Chuyển khách sang phòng khác và bảo toàn lịch sử cùng cọc thực nhận. |
| Các bước thực hiện | 1. Chọn hợp đồng đang có hiệu lực và phòng mới còn trống, đủ sức chứa.<br>2. Nhập ngày chuyển, giá thuê mới, cọc mới và phụ phí nếu có.<br>3. Hệ thống kiểm tra cả hai phòng, hợp đồng và các khoản cần đối soát, đồng thời ngăn việc cập nhật trùng trong lúc chuyển phòng.<br>4. Kết thúc hợp đồng cũ, tạo hợp đồng mới, liên kết hợp đồng chuyển tiếp và ghi phần cọc đã chuyển bằng giao dịch nội bộ. |
| Tham chiếu | Hợp đồng thuê phòng |

Hợp đồng có các trạng thái: bản nháp, đang có hiệu lực, hết hạn, đã kết thúc và đã hủy. Quản trị viên không được tùy ý chuyển hợp đồng nháp hoặc đã hủy sang có hiệu lực. Hợp đồng đã chuyển phòng hoặc quyết toán không được mở lại. Nếu không yêu cầu tiền cọc, khách có thể hoàn tất thủ tục thuê sau khi ký xác nhận hợp lệ.

### 2.6.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quản lý hợp đồng và ký xác nhận](docs/bao-cao/hinh/tuan-tu-hopdong.png)

*Hình 12. Biểu đồ tuần tự quản lý hợp đồng và ký xác nhận*

### 2.6.6. Thiết kế giao diện

Danh sách hợp đồng phân biệt rõ nháp chưa hoàn tất, đang hoạt động và đã hủy. Trang chi tiết trình bày phòng, khách, thời hạn, giá thuê, cọc và lịch sử hóa đơn; quản trị viên có thể tải PDF hợp đồng. Màn hình ký đặt nội dung hợp đồng cạnh vùng chữ ký và hướng dẫn bước tiếp theo. Đây là cơ chế lưu ảnh chữ ký xác nhận, chưa có cơ sở kết luận là dịch vụ chữ ký số được chứng thực.

## 2.7. Lập hóa đơn và tính điện nước

### 2.7.1. Giới thiệu chức năng

Hóa đơn ghi nhận nghĩa vụ thanh toán của một hợp đồng. Ngoài tiền phòng, hệ thống lưu chỉ số đầu kỳ, cuối kỳ, lượng sử dụng và thành tiền điện nước. Chức năng lập hóa đơn hàng loạt gồm bước chọn kỳ và phòng, xem trước kết quả do hệ thống tính, sau đó xác nhận tạo hóa đơn.

### 2.7.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng lập hóa đơn và tính điện nước](docs/bao-cao/hinh/usecase-hoadon.png)

*Hình 13. Biểu đồ ca sử dụng lập hóa đơn và tính điện nước*

### 2.7.3. Thiết kế cơ sở dữ liệu

**Bảng 14. Cấu trúc bảng invoices**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã hóa đơn |
| contract_id | bigint unsigned | Không | FK |  | Hợp đồng |
| type | enum | Không |  | monthly | monthly, deposit, settlement, adjustment |
| month | tinyint unsigned | Có | UQ ghép | NULL | Tháng, có thể rỗng với cọc |
| year | smallint unsigned | Có | UQ ghép | NULL | Năm, có thể rỗng với cọc |
| room_fee | decimal(12,0) | Không |  |  | Tiền phòng |
| electricity_old / electricity_new | decimal(10,2) | Không |  | 0 | Chỉ số điện đầu và cuối |
| electricity_usage | decimal(10,2) | Không |  | 0 | Điện sử dụng |
| electricity_fee | decimal(12,0) | Không |  | 0 | Tiền điện |
| water_old / water_new | decimal(10,2) | Không |  | 0 | Chỉ số nước đầu và cuối |
| water_usage | decimal(10,2) | Không |  | 0 | Nước sử dụng |
| water_fee | decimal(12,0) | Không |  | 0 | Tiền nước |
| service_fee | decimal(12,0) | Không |  | 0 | Dịch vụ và phí |
| total | decimal(12,0) | Không |  |  | Tổng phải thu |
| paid_amount | decimal(12,0) | Không |  | 0 | Tổng đã ghi thu |
| refunded_amount | decimal(12,0) | Không |  | 0 | Tổng đã hoàn |
| debt | decimal(12,0) | Không |  | 0 | Còn phải thu |
| due_date | date | Không |  |  | Hạn thanh toán |
| status | enum | Không |  | unpaid | unpaid, partial, paid, overdue |
| voided_at | timestamp | Có |  | NULL | Mốc vô hiệu công nợ |
| notes | text | Có |  | NULL | Ghi chú |

Hệ thống kiểm soát việc lập trùng hóa đơn theo hợp đồng, loại hóa đơn, tháng và năm. Hóa đơn tiền cọc không bắt buộc có kỳ thu tiền, nên quy trình tạo hóa đơn còn kiểm tra riêng để tránh lập trùng khoản cọc.

### 2.7.4. Quy trình nghiệp vụ

**a) Xem trước hóa đơn hàng loạt**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Kiểm tra tiền phải thu trước khi tạo công nợ. |
| Các bước thực hiện | 1. Chọn tháng, chi nhánh và hạn thanh toán.<br>2. Nhập chỉ số mới, chọn các phòng cần lập hóa đơn.<br>3. Hệ thống kiểm tra chỉ số mới không nhỏ hơn chỉ số cũ và chỉ số cũ khớp kỳ trước.<br>4. Tính tiền theo giá hợp đồng và dịch vụ hoạt động, lưu bản xem trước trong lần làm việc hiện tại với thời hạn 20 phút. |
| Tham chiếu | Hóa đơn và số tiền phải thu |

**b) Xác nhận hóa đơn**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Ghi các hóa đơn có kết quả trùng bản đã xem trước. |
| Các bước thực hiện | 1. Xác nhận bản xem trước trong cùng lần làm việc.<br>2. Kiểm soát việc cập nhật các phòng và hợp đồng được chọn để tránh lập trùng.<br>3. Tính lại và kiểm tra chưa có hóa đơn trùng kỳ; nếu dữ liệu hoặc giá thay đổi thì yêu cầu xem trước lại.<br>4. Lưu các hóa đơn khi các bước kiểm tra hợp lệ, sau đó xóa bản xem trước đã dùng. |
| Tham chiếu | Hóa đơn và số tiền phải thu |

Tiền điện bằng lượng điện sử dụng nhân đơn giá, tiền nước tương tự; kết quả thành tiền được làm tròn về số nguyên đồng. Tiền phòng trong hóa đơn hàng tháng được tính theo giá thuê tháng của hợp đồng, không tự chia theo số ngày ở. Phí cố định chỉ lấy từ dịch vụ và liên kết dịch vụ đang bật. Hệ thống không cho lập hóa đơn tháng mới cho hợp đồng đã quyết toán.

### 2.7.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự lập hóa đơn và tính điện nước](docs/bao-cao/hinh/tuan-tu-hoadon.png)

*Hình 14. Biểu đồ tuần tự lập hóa đơn và tính điện nước*

### 2.7.6. Thiết kế giao diện

Bảng lập hóa đơn hàng loạt gồm ô chọn phòng, chỉ số cũ và mới của điện nước, giá áp dụng và tổng tiền dự kiến. Trang xem trước tách các khoản phí để quản trị viên kiểm tra. Trang chi tiết hóa đơn của cả quản trị viên và người thuê dùng chỉ số cùng số tiền đã lưu, tránh làm thay đổi cách hiểu hóa đơn cũ khi biểu phí hiện tại đã đổi.

## 2.8. Thu tiền và đối soát thanh toán

### 2.8.1. Giới thiệu chức năng

Một hóa đơn có thể có nhiều khoản thu. Thanh toán trực tuyến sử dụng đơn thanh toán riêng, liên kết tới hóa đơn và chứa mã đơn duy nhất. Hệ thống chỉ ghi nhận giao dịch từ thông báo xác nhận thanh toán đã xác minh chữ ký. Các khoản đến muộn, trả thừa hoặc gắn với hóa đơn đã vô hiệu được giữ lịch sử và đưa vào đối soát.

### 2.8.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Người thuê và quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng thu tiền và đối soát thanh toán](docs/bao-cao/hinh/usecase-thanhtoan.png)

*Hình 15. Biểu đồ ca sử dụng thu tiền và đối soát thanh toán*

### 2.8.3. Thiết kế cơ sở dữ liệu

**Bảng 15. Cấu trúc bảng payments**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã phiếu thu |
| invoice_id | bigint unsigned | Không | FK |  | Hóa đơn |
| amount | decimal(12,0) | Không |  |  | Số tiền |
| method | enum | Không |  | cash | cash, transfer, other |
| reference_code | varchar(255) | Có |  | NULL | Tham chiếu |
| paid_at | timestamp | Không |  | Hiện tại | Ngày ghi nhận |
| received_by | varchar(255) | Có |  | NULL | Bên ghi thu |
| note | text | Có |  | NULL | Ghi chú |
| payment_order_id | bigint unsigned | Có | FK | NULL | Đơn thanh toán |
| gateway_reference | varchar(160) | Có | UQ | NULL | Khóa chống ghi lặp |
| requires_review | boolean | Không |  | 0 | Cần đối soát |
| kind | varchar(30) | Không |  | receipt | receipt, deposit_application, deposit_transfer |

**Bảng 16. Cấu trúc bảng payment_orders**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã đơn |
| invoice_id | bigint unsigned | Không | FK |  | Hóa đơn |
| order_code | bigint unsigned | Không | UQ |  | Mã đối chiếu PayOS |
| amount | decimal(12,0) | Không |  |  | Số yêu cầu trả |
| paid_amount | decimal(12,0) | Không |  | 0 | Số đã ghi nhận |
| status | varchar(20) | Không |  | pending | Trạng thái đơn |
| checkout_url | text | Có |  | NULL | Đường dẫn thanh toán |

**Bảng 17. Cấu trúc bảng payment_resolutions**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã đối soát |
| payment_id | bigint unsigned | Không | FK, UQ |  | Phiếu thu được xử lý |
| outcome | varchar(20) | Không |  |  | Kết quả giữ hoặc hoàn |
| refund_amount | decimal(12,0) | Không |  | 0 | Số đã hoàn |
| reference | varchar(255) | Có |  | NULL | Tham chiếu hoàn |
| evidence_path | varchar(255) | Có |  | NULL | Chứng từ riêng tư |
| reason | text | Không |  |  | Lý do |
| resolved_by | bigint unsigned | Không | FK |  | Người xử lý |
| resolved_at | timestamp | Không |  |  | Thời điểm xử lý |

### 2.8.4. Quy trình nghiệp vụ

**a) Thanh toán qua PayOS**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Thanh toán đúng số dư còn thiếu của hóa đơn. |
| Các bước thực hiện | 1. Người thuê mở hóa đơn của mình và chọn thanh toán.<br>2. Hệ thống kiểm tra quyền, trạng thái và số dư rồi tạo hoặc dùng lại đơn thanh toán đang chờ có cùng số tiền.<br>3. Khách thực hiện thanh toán tại trang PayOS.<br>4. Thông báo xác nhận thanh toán hợp lệ được đối chiếu bằng mã đơn thanh toán; dịch vụ ghi phiếu thu, cập nhật công nợ và xử lý điều kiện kích hoạt hợp đồng nếu là tiền cọc. |
| Tham chiếu | Lịch sử thanh toán và kết quả đối soát |

**b) Đối soát khoản thu**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Xử lý khoản cần kiểm tra và lưu bằng chứng hoàn tiền. |
| Các bước thực hiện | 1. Quản trị viên mở danh sách phiếu thu cần đối soát.<br>2. Chọn giữ lại có lý do hoặc ghi nhận số tiền đã hoàn.<br>3. Nếu hoàn tiền, nhập mã tham chiếu và tải chứng từ; hệ thống kiểm tra giới hạn có thể hoàn.<br>4. Lưu kết quả một lần, cập nhật tiền hoàn trên hóa đơn và giữ nguyên phiếu thu gốc. |
| Tham chiếu | Lịch sử thanh toán và kết quả đối soát |

Trang kết quả thanh toán chỉ dùng để thông báo, không phải căn cứ xác nhận đã thu tiền. Mỗi giao dịch có một mã tham chiếu riêng để tránh ghi nhận hai lần. Với tiền cọc đặt phòng, hợp đồng chỉ có hiệu lực khi đã nhận đủ tiền, khách đã ký, thời gian giữ chỗ còn hạn và phòng vẫn được giữ hợp lệ. Chức năng hoàn tiền trong ứng dụng ghi nhận khoản đã hoàn bên ngoài, không tự chuyển tiền ngân hàng.

### 2.8.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự thu tiền và đối soát thanh toán](docs/bao-cao/hinh/tuan-tu-thanhtoan.png)

*Hình 16. Biểu đồ tuần tự thu tiền và đối soát thanh toán*

### 2.8.6. Thiết kế giao diện

Chi tiết hóa đơn hiển thị tổng phải thu, đã thu, đã hoàn, số còn nợ và lịch sử thanh toán. Mục đối soát cung cấp trạng thái cần kiểm tra, thông tin giao dịch, lý do và chứng từ riêng tư. Trang quay về từ PayOS chỉ thông báo trạng thái đã xác nhận bởi hệ thống, tránh khẳng định đã thu khi chưa có thông báo xác nhận thanh toán hợp lệ.

## 2.9. Quyết toán trả phòng và hoàn cọc

### 2.9.1. Giới thiệu chức năng

Quyết toán tập hợp công nợ còn lại, tiền phòng cuối kỳ, điện nước chốt, hư hỏng và phụ phí khi người thuê trả phòng. Hệ thống xác định cọc đang giữ có thể dùng để bù nợ, số còn phải thu và nghĩa vụ hoàn cọc. Kết quả chốt được lưu thành biên bản để truy lại cách tính.

### 2.9.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quyết toán trả phòng và hoàn cọc](docs/bao-cao/hinh/usecase-quyettoan.png)

*Hình 17. Biểu đồ ca sử dụng quyết toán trả phòng và hoàn cọc*

### 2.9.3. Thiết kế cơ sở dữ liệu

**Bảng 18. Cấu trúc bảng contract_settlements**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã quyết toán |
| contract_id | bigint unsigned | Không | FK, UQ |  | Hợp đồng |
| invoice_id | bigint unsigned | Có | FK | NULL | Hóa đơn chốt |
| checkout_date | date | Không |  |  | Ngày trả phòng |
| breakdown | json | Không |  |  | Chi tiết cách tính |
| deposit_held | decimal(12,0) | Không |  |  | Cọc đang giữ |
| deposit_applied | decimal(12,0) | Không |  |  | Cọc đã bù nợ |
| refund_due | decimal(12,0) | Không |  |  | Nghĩa vụ hoàn |
| cash_due | decimal(12,0) | Không |  |  | Số thu thêm |
| refund_reference | varchar(255) | Có |  | NULL | Tham chiếu hoàn |
| refund_evidence_path | varchar(255) | Có |  | NULL | Chứng từ hoàn |
| refunded_at | timestamp | Có |  | NULL | Thời điểm đã hoàn |
| refunded_by | bigint unsigned | Có | FK | NULL | Người xác nhận hoàn |
| handover_notes | text | Không |  |  | Biên bản bàn giao |
| created_by | bigint unsigned | Không | FK |  | Người chốt |

### 2.9.4. Quy trình nghiệp vụ

**a) Chốt quyết toán**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Kết thúc hợp đồng với số liệu công nợ đã được kiểm tra. |
| Các bước thực hiện | 1. Mở hợp đồng đang có hiệu lực và chọn quyết toán.<br>2. Nhập ngày trả phòng không vượt hôm nay, chỉ số chốt, hư hỏng, phụ phí và biên bản bàn giao.<br>3. Xem trước các khoản phải thu, cọc bù nợ, số phải hoàn và số thu thêm.<br>4. Xác nhận; hệ thống kiểm soát việc cập nhật, tính lại, tạo hóa đơn quyết toán, phân bổ cọc và chuyển hợp đồng sang đã kết thúc. |
| Tham chiếu | Biên bản quyết toán trả phòng |

**b) Ghi nhận hoàn cọc**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Xác nhận nghĩa vụ hoàn đã được thực hiện. |
| Các bước thực hiện | 1. Mở biên bản có số tiền cần hoàn lớn hơn 0.<br>2. Nhập mã tham chiếu và chứng từ hoàn.<br>3. Hệ thống kiểm tra biên bản chưa được xác nhận hoàn.<br>4. Ghi thời điểm, người thực hiện và chứng từ; không lặp lại khoản hoàn. |
| Tham chiếu | Biên bản quyết toán trả phòng |

Nếu tháng trả phòng chưa có hóa đơn tháng, tiền phòng được tính từ ngày bắt đầu ở trong tháng đến ngày trả phòng, bao gồm ngày trả, chia số ngày của tháng. Nếu đã có hóa đơn tháng, không lập lại tiền phòng và phí cố định. Cọc được bù vào nợ cũ trước rồi đến hóa đơn chốt. Phí đã quyết toán bị khóa nhưng công nợ còn lại vẫn có thể được thu.

### 2.9.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quyết toán trả phòng và hoàn cọc](docs/bao-cao/hinh/tuan-tu-quyettoan.png)

*Hình 18. Biểu đồ tuần tự quyết toán trả phòng và hoàn cọc*

### 2.9.6. Thiết kế giao diện

Biểu mẫu quyết toán chia nhóm chỉ số điện nước, chi phí bổ sung, cọc đang giữ và nội dung bàn giao. Bản xem trước làm rõ nguồn công nợ và số cọc phân bổ. Trang biên bản thể hiện nghĩa vụ hoàn tách khỏi trạng thái đã hoàn; người thuê xem được thông tin quyết toán trong chi tiết hợp đồng của mình.

## 2.10. Quản lý báo cáo sự cố

### 2.10.1. Giới thiệu chức năng

Báo cáo sự cố kết nối yêu cầu hỗ trợ của người thuê với công việc xử lý của người quản lý. Phiếu gắn với hợp đồng, có tiêu đề, mô tả, mức ưu tiên và ảnh minh họa tùy chọn. Quản trị viên theo dõi danh sách, phản hồi và thay đổi trạng thái xử lý.

### 2.10.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Người thuê và quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quản lý báo cáo sự cố](docs/bao-cao/hinh/usecase-suco.png)

*Hình 19. Biểu đồ ca sử dụng quản lý báo cáo sự cố*

### 2.10.3. Thiết kế cơ sở dữ liệu

**Bảng 19. Cấu trúc bảng maintenance_tickets**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã phiếu |
| contract_id | bigint unsigned | Không | FK |  | Hợp đồng |
| title | varchar(255) | Không |  |  | Tiêu đề |
| description | text | Có |  | NULL | Mô tả |
| image_path | varchar(255) | Có |  | NULL | Ảnh sự cố |
| priority | enum | Không |  | medium | low, medium, high |
| status | enum | Không |  | pending | pending, in_progress, done, cancelled |
| admin_response | text | Có |  | NULL | Phản hồi |
| resolved_at | timestamp | Có |  | NULL | Mốc hoàn thành |

### 2.10.4. Quy trình nghiệp vụ

**a) Gửi phiếu sự cố**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Ghi nhận yêu cầu sửa chữa từ người thuê hiện có hợp đồng. |
| Các bước thực hiện | 1. Người thuê mở mục Sự cố và chọn tạo phiếu.<br>2. Nhập tiêu đề, mô tả, mức ưu tiên và ảnh nếu có.<br>3. Hệ thống lấy hợp đồng đang có hiệu lực của người đang đăng nhập; ảnh được giới hạn 5 MB và định dạng cho phép.<br>4. Lưu phiếu và tạo thông báo cho quản trị viên theo cấu hình. |
| Tham chiếu | Phiếu báo sự cố |

**b) Xử lý phiếu**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Cập nhật tiến độ và phản hồi cho người thuê. |
| Các bước thực hiện | 1. Quản trị viên mở phiếu và kiểm tra phòng, khách cùng nội dung sự cố.<br>2. Chọn trạng thái chờ xử lý, đang xử lý, đã hoàn thành hoặc đã hủy.<br>3. Nhập nội dung phản hồi và lưu.<br>4. Khi chuyển sang đã hoàn thành lần đầu từ trạng thái khác, lưu thời điểm hoàn thành. |
| Tham chiếu | Phiếu báo sự cố |

Người chưa có hợp đồng đang có hiệu lực không được tạo phiếu sự cố mới. Người thuê chỉ xem được các phiếu gắn với hợp đồng của mình. Hệ thống hiện chưa có chức năng phân công kỹ thuật viên hoặc quản lý vật tư sửa chữa.

### 2.10.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quản lý báo cáo sự cố](docs/bao-cao/hinh/tuan-tu-suco.png)

*Hình 20. Biểu đồ tuần tự quản lý báo cáo sự cố*

### 2.10.6. Thiết kế giao diện

Danh sách phiếu thể hiện tiêu đề, phòng, người gửi, mức ưu tiên và trạng thái. Màn hình người thuê tập trung vào việc gửi và theo dõi; màn hình quản trị tập trung vào phản hồi và cập nhật tiến độ. Chi tiết phiếu đặt nội dung mô tả và ảnh cạnh thông tin hợp đồng để tránh xử lý nhầm phòng.

## 2.11. Quản lý thông báo và nhắc hạn

### 2.11.1. Giới thiệu chức năng

Thông báo chung lưu nội dung áp dụng toàn hệ thống hoặc một chi nhánh; thông báo cá nhân ghi nhận các sự kiện như hóa đơn, sự cố và đặt phòng. Dịch vụ nhắc hạn tạo thông báo trong hệ thống khi hóa đơn gần hạn, quá hạn hoặc hợp đồng sắp kết thúc, đồng thời lưu lịch sử gửi để tránh nhắc trùng.

### 2.11.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên và người thuê. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng quản lý thông báo và nhắc hạn](docs/bao-cao/hinh/usecase-thongbao.png)

*Hình 21. Biểu đồ ca sử dụng quản lý thông báo và nhắc hạn*

### 2.11.3. Thiết kế cơ sở dữ liệu

**Bảng 20. Cấu trúc bảng announcements**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã thông báo |
| house_id | bigint unsigned | Có | FK | NULL | NULL áp dụng chung |
| title | varchar(255) | Không |  |  | Tiêu đề |
| content | text | Không |  |  | Nội dung |
| type | enum | Không |  | notice | notice, warning, event |
| is_pinned | boolean | Không |  | 0 | Ghim |
| published_at | timestamp | Có |  | NULL | Mốc đăng |

**Bảng 21. Cấu trúc bảng notifications**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | uuid | Không | PK |  | Mã thông báo |
| type | varchar(255) | Không |  |  | Lớp thông báo |
| notifiable_type | varchar(255) | Không | Index ghép |  | Loại bên nhận |
| notifiable_id | bigint unsigned | Không | Index ghép |  | Mã bên nhận |
| data | text | Không |  |  | Nội dung thông báo |
| read_at | timestamp | Có |  | NULL | Thời điểm đọc |

**Bảng 22. Cấu trúc bảng reminder_deliveries**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã gửi |
| delivery_key | varchar(255) | Không | UQ |  | Khóa chống trùng |
| user_id | bigint unsigned | Không | FK |  | Người nhận |
| kind | varchar(30) | Không |  |  | Loại nhắc |
| subject_type | varchar(20) | Không |  |  | Loại đối tượng |
| subject_id | bigint unsigned | Không |  |  | Mã đối tượng nghiệp vụ |
| sent_at | timestamp | Không |  |  | Mốc đã gửi |

### 2.11.4. Quy trình nghiệp vụ

**a) Soạn thông báo**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Công bố nội dung chung hoặc nội dung cho một chi nhánh. |
| Các bước thực hiện | 1. Quản trị viên nhập tiêu đề và nội dung.<br>2. Chọn chi nhánh hoặc để trống cho toàn hệ thống; chọn loại và ghim nếu cần.<br>3. Chọn đăng ngay hoặc lưu nháp.<br>4. Hệ thống kiểm tra dữ liệu, lưu thời điểm đăng khi đăng ngay và trả về danh sách. |
| Tham chiếu | Thông báo và lịch sử nhắc hạn |

**b) Gửi nhắc hạn**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Nhắc đúng đối tượng theo khoảng thời gian cấu hình. |
| Các bước thực hiện | 1. Hệ thống gửi nhắc theo lịch hoặc khi quản trị viên chọn gửi.<br>2. Lọc hóa đơn còn nợ, chưa vô hiệu và hợp đồng nằm trong khoảng sắp hết hạn.<br>3. Kiểm tra người nhận, nội dung cần nhắc và lần gửi trong chu kỳ.<br>4. Chỉ tạo thông báo nếu chưa gửi trong chu kỳ đó; lưu thời điểm gửi để đối chiếu. |
| Tham chiếu | Thông báo và lịch sử nhắc hạn |

Hệ thống được thiết kế để gửi nhắc lúc 08:00 theo múi giờ đã cài đặt; cần kiểm tra việc chạy tự động khi triển khai. Nhắc hóa đơn được gửi đến người thuê. Nhắc hợp đồng sắp kết thúc được gửi đến người thuê và quản trị viên. Khi nghiệm thu, cần kiểm tra việc ẩn thông báo còn ở dạng nháp vì phần hiển thị cho người thuê hiện chưa lọc theo thời điểm đăng.

### 2.11.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự quản lý thông báo và nhắc hạn](docs/bao-cao/hinh/tuan-tu-thongbao.png)

*Hình 22. Biểu đồ tuần tự quản lý thông báo và nhắc hạn*

### 2.11.6. Thiết kế giao diện

Khu quản trị có danh sách thông báo, biểu mẫu soạn và trang cấu hình nhắc hạn. Người dùng mở biểu tượng thông báo để xem nội dung và đánh dấu đã đọc. Đường dẫn trong thông báo đặt phòng được kiểm tra quyền sở hữu trước khi mở; trạng thái không còn phù hợp phải có thông điệp rõ để khách biết bước tiếp theo.

## 2.12. Cài đặt hệ thống

### 2.12.1. Giới thiệu chức năng

Cài đặt hệ thống tập trung thông tin nhận diện trang, thông tin liên hệ, tham số tài chính, lựa chọn thông báo và tài khoản quản trị. Các lựa chọn cài đặt được lưu theo từng mục và nhóm, giúp các màn hình sử dụng cùng một nguồn thông tin thay vì lặp giá trị cố định.

### 2.12.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng cài đặt hệ thống](docs/bao-cao/hinh/usecase-caidat.png)

*Hình 23. Biểu đồ ca sử dụng cài đặt hệ thống*

### 2.12.3. Thiết kế cơ sở dữ liệu

**Bảng 23. Cấu trúc bảng settings**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã cấu hình |
| key | varchar(255) | Không | UQ |  | Khóa |
| value | text | Có |  | NULL | Giá trị |
| group | varchar(255) | Không |  | general | Nhóm cấu hình |

### 2.12.4. Quy trình nghiệp vụ

**a) Lưu cấu hình chung**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Cập nhật nhận diện và thông tin liên hệ. |
| Các bước thực hiện | 1. Mở mục cài đặt chung.<br>2. Nhập tên trang, khẩu hiệu và thông tin liên hệ.<br>3. Hệ thống kiểm tra tên trang bắt buộc và định dạng email nếu có.<br>4. Lưu các lựa chọn và hiển thị thông báo thành công. |
| Tham chiếu | Cài đặt hệ thống |

**b) Cập nhật tài khoản**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Điều chỉnh thông tin đăng nhập của quản trị viên hiện tại. |
| Các bước thực hiện | 1. Mở mục tài khoản và sửa tên hoặc email.<br>2. Nếu đổi mật khẩu, nhập mật khẩu mới và xác nhận.<br>3. Hệ thống kiểm tra email duy nhất và điều kiện mật khẩu.<br>4. Lưu mật khẩu mới ở dạng được bảo vệ và cập nhật tài khoản hiện tại. |
| Tham chiếu | Cài đặt hệ thống |

Số ngày đến hạn hóa đơn được giới hạn từ 1 đến 60. Phần cài đặt có thuế suất và mức phạt chậm trả, nhưng hai thông số này chưa được đưa vào công thức tính hóa đơn. Vì vậy, hệ thống hiện chưa tự tính thuế hoặc tiền phạt chậm trả. Thông tin kết nối thanh toán được lưu riêng trong cấu hình hệ thống.

### 2.12.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự cài đặt hệ thống](docs/bao-cao/hinh/tuan-tu-caidat.png)

*Hình 24. Biểu đồ tuần tự cài đặt hệ thống*

### 2.12.6. Thiết kế giao diện

Trang cài đặt chia thành các mục chung, tài chính, thông báo và tài khoản. Mỗi mục hiển thị các thông tin tương ứng, thông báo lỗi nằm gần dữ liệu nhập. Thao tác thay đổi mật khẩu chỉ thực hiện khi người dùng nhập mật khẩu mới; trường trống không được hiểu là xóa mật khẩu hiện có.

## 2.13. Tổng quan và báo cáo thu chi

### 2.13.1. Giới thiệu chức năng

Bảng điều khiển tập hợp số chi nhánh, phòng, phòng đang thuê, khách, công nợ và công việc cần xử lý. Báo cáo tài chính tổng hợp theo ngày thực thu, khoản chi, hoàn tiền và các biến động cọc. Việc tách tiền cọc khỏi khoản thu tiền thuê giúp đọc dòng tiền và kết quả kinh doanh theo đúng ý nghĩa từng khoản.

### 2.13.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Quản trị viên. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng tổng quan và báo cáo thu chi](docs/bao-cao/hinh/usecase-baocao.png)

*Hình 25. Biểu đồ ca sử dụng tổng quan và báo cáo thu chi*

### 2.13.3. Thiết kế cơ sở dữ liệu

**Bảng 24. Cấu trúc bảng expenses**

| Tên trường | Kiểu dữ liệu | Null | Khóa | Mặc định | Diễn giải |
| --- | --- | --- | --- | --- | --- |
| id | bigint unsigned | Không | PK | Tự tăng | Mã khoản chi |
| submission_key | uuid | Không | UQ |  | Khóa chặn gửi lặp |
| house_id | bigint unsigned | Có | FK | NULL | Chi nhánh hoặc chi chung |
| category | varchar(30) | Không |  |  | Loại chi |
| description | varchar(255) | Không |  |  | Diễn giải |
| amount | decimal(12,0) | Không |  |  | Số tiền |
| spent_on | date | Không |  |  | Ngày chi |
| reference | varchar(255) | Có |  | NULL | Tham chiếu |
| evidence_path | varchar(255) | Có |  | NULL | Chứng từ riêng |
| created_by | bigint unsigned | Không | FK |  | Người tạo |
| voided_at | timestamp | Có |  | NULL | Mốc hủy |
| voided_by | bigint unsigned | Có | FK | NULL | Người hủy |
| void_reason | text | Có |  | NULL | Lý do hủy |

### 2.13.4. Quy trình nghiệp vụ

**a) Ghi chi phí**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Theo dõi khoản chi kèm lịch sử và chứng từ. |
| Các bước thực hiện | 1. Quản trị viên chọn loại chi phí, chi nhánh nếu có, ngày chi và số tiền.<br>2. Tải chứng từ hoặc nhập tham chiếu khi cần.<br>3. Hệ thống kiểm tra thông tin và ngăn ghi nhận trùng khi biểu mẫu được gửi nhiều lần.<br>4. Lưu khoản chi; nếu cần hủy, ghi lý do và thời điểm hủy thay vì xóa lịch sử. |
| Tham chiếu | Thông tin thu chi |

**b) Xem và xuất báo cáo**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Tổng hợp giao dịch theo thời gian và phạm vi chi nhánh. |
| Các bước thực hiện | 1. Chọn khoảng ngày và chi nhánh.<br>2. Hệ thống tổng hợp phiếu thu theo ngày thu tiền, chi phí chưa hủy theo ngày chi và các khoản hoàn đã ghi nhận.<br>3. Phân loại thu tiền thuê, thu cọc, bù cọc, hoàn và chi phí.<br>4. Hiển thị tổng hợp và xuất bảng dữ liệu; chuyển cọc giữa hợp đồng không tính là tiền mới thu. |
| Tham chiếu | Thông tin thu chi |

Bảng tổng quan tính số đã thu theo kỳ hóa đơn, còn báo cáo thu chi tổng hợp theo ngày giao dịch thực tế; vì vậy, hai chỉ tiêu có thể khác nhau. Chỉ tiêu kết quả thu chi được tính từ khoản thu tiền thuê, chi phí và khoản hoàn liên quan, chưa thay thế báo cáo lợi nhuận kế toán. Tiền cọc nhận và hoàn cọc được theo dõi riêng.

### 2.13.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự tổng quan và báo cáo thu chi](docs/bao-cao/hinh/tuan-tu-baocao.png)

*Hình 26. Biểu đồ tuần tự tổng quan và báo cáo thu chi*

### 2.13.6. Thiết kế giao diện

Bảng tổng quan dùng thẻ số liệu, biểu đồ theo tháng và các danh sách gần đây. Trang báo cáo có bộ lọc ngày và chi nhánh, tổng các nhóm tiền và bảng giao dịch chi tiết. Các khoản hủy chi phí vẫn có dấu vết nhưng bị loại khỏi tổng hợp đang có hiệu lực; nút xuất dữ liệu cho phép mang bảng thu chi sang phần mềm bảng tính.

## 2.14. Đăng ký đăng nhập và phân quyền

### 2.14.1. Giới thiệu chức năng

Tài khoản giúp người dùng truy cập đúng khu vực được cấp quyền. Khách tự đăng ký tài khoản để gửi yêu cầu thuê phòng. Khi yêu cầu được duyệt, tài khoản được chuyển sang nhóm người thuê để tiếp tục thủ tục và sử dụng các tiện ích trong thời gian thuê. Quyền quản trị chỉ được cấp riêng, không được tạo qua biểu mẫu đăng ký công khai.

### 2.14.2. Tác nhân và biểu đồ ca sử dụng

Tác nhân tham gia: Khách truy cập và người dùng. Các mục tiêu được mô tả bằng ca sử dụng tập trung vào kết quả nghiệp vụ mà người dùng thực hiện. Điều kiện dữ liệu và nhánh lỗi được trình bày trong quy trình phía dưới.

![Biểu đồ ca sử dụng đăng ký đăng nhập và phân quyền](docs/bao-cao/hinh/usecase-taikhoan.png)

*Hình 27. Biểu đồ ca sử dụng đăng ký đăng nhập và phân quyền*

### 2.14.3. Thiết kế cơ sở dữ liệu

Chức năng sử dụng thông tin tài khoản đã trình bày tại mục 2.4 và các bảng quản lý vai trò, quyền truy cập của thư viện Spatie. Các bảng này xác định mỗi tài khoản được sử dụng những chức năng nào.

### 2.14.4. Quy trình nghiệp vụ

**a) Đăng nhập**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Xác thực tài khoản và mở khu vực phù hợp. |
| Các bước thực hiện | 1. Nhập email và mật khẩu.<br>2. Hệ thống thực hiện xác thực và giới hạn thử đăng nhập.<br>3. Đăng nhập thành công thì hệ thống tạo lần làm việc mới cho tài khoản.<br>4. Quản trị viên vào bảng tổng quan quản trị, người thuê vào bảng tổng quan người thuê, khách hàng vào danh sách yêu cầu đặt thuê. |
| Tham chiếu | Tài khoản và quyền sử dụng |

**b) Đăng xuất**

| Mục | Nội dung |
| --- | --- |
| Mục đích | Kết thúc lần truy cập hiện tại. |
| Các bước thực hiện | 1. Người dùng chọn đăng xuất.<br>2. Hệ thống kết thúc trạng thái đăng nhập.<br>3. Xóa thông tin đăng nhập tạm thời và làm mới mã bảo vệ khi gửi biểu mẫu.<br>4. Chuyển về trang chủ công khai. |
| Tham chiếu | Tài khoản và quyền sử dụng |

Khu quản trị và khu người thuê đều yêu cầu đăng nhập và kiểm tra quyền truy cập. Hệ thống hiện chưa bắt buộc xác minh email ở tất cả tài khoản. Khi mở hợp đồng, hóa đơn hoặc giấy tờ, hệ thống còn kiểm tra người dùng có quyền xem thông tin đó hay không.

### 2.14.5. Thiết kế quy trình xử lý

Biểu đồ tuần tự mô tả luồng chính với dữ liệu hợp lệ. Các yêu cầu không thỏa điều kiện dừng tại bước kiểm tra, trả lỗi cho giao diện và không được trình bày như một lần ghi thành công.

![Biểu đồ tuần tự đăng ký đăng nhập và phân quyền](docs/bao-cao/hinh/tuan-tu-taikhoan.png)

*Hình 28. Biểu đồ tuần tự đăng ký đăng nhập và phân quyền*

### 2.14.6. Thiết kế giao diện

Màn hình đăng nhập cung cấp email, mật khẩu, lựa chọn ghi nhớ và liên kết khôi phục mật khẩu. Màn hình đăng ký thu thập họ tên, email, điện thoại và mật khẩu theo biểu mẫu hiện có. Thông báo lỗi cần xác định trường sai và giữ dữ liệu được phép nhập lại; mật khẩu không được đưa vào đường dẫn hoặc nội dung báo cáo.

# CHƯƠNG 3 XÂY DỰNG VÀ KIỂM THỬ WEBSITE QUẢN LÝ PHÒNG TRỌ

## 3.1. Môi trường và công nghệ phát triển

**Bảng 25. Môi trường và công nghệ phát triển**

| Thành phần | Phiên bản hoặc căn cứ | Vai trò |
| --- | --- | --- |
| PHP | Yêu cầu PHP từ 8.1 đến dưới 9.0 | Ngôn ngữ dùng để xây dựng chức năng xử lý |
| Laravel | 10.50.2 | Xử lý yêu cầu, quản lý dữ liệu và tạo giao diện |
| Spatie Permission | 6.25.0 | Quản lý quyền truy cập |
| Bộ công cụ PayOS | 1.0.6 | Tạo liên kết và xác minh thông báo xác nhận thanh toán |
| Laravel Dompdf | v3.1.2 | Xuất PDF hợp đồng |
| Tailwind CSS | 3.4.19 | Định dạng và bố trí giao diện |
| Vite | 5.4.21 | Chuẩn bị các tệp giao diện để chạy ứng dụng |
| Alpine.js | 3.15.11 | Tương tác phía trình duyệt |
| Kaiadmin và Bootstrap | Bộ giao diện đang sử dụng | Khung giao diện quản trị |
| MySQL hoặc hệ tương thích | Cấu trúc dữ liệu đã thiết kế | Lưu trữ dữ liệu quan hệ |

Các phiên bản trong bảng được xác định từ tệp ghi nhận thư viện của dự án. Phiên bản thực tế khi chạy có thể khác và cần được kiểm tra lúc triển khai. Cách tổ chức xử lý và quản lý dữ liệu được đối chiếu với tài liệu Laravel 10; việc phân quyền được đối chiếu với tài liệu Spatie Permission phiên bản 6 [1], [2], [4].

## 3.2. Kiến trúc và tổ chức ứng dụng

![Mô hình xử lý yêu cầu trong ứng dụng](docs/bao-cao/hinh/kientruc.png)

*Hình 29. Mô hình xử lý yêu cầu trong ứng dụng*

Hệ thống được tổ chức theo mô hình MVC, gồm ba phần chính: quản lý dữ liệu, xử lý yêu cầu và hiển thị nội dung. Khi người dùng thao tác, hệ thống kiểm tra đăng nhập và quyền truy cập, xử lý nghiệp vụ, lấy hoặc lưu dữ liệu rồi trả kết quả lên màn hình. Các chức năng như tính hóa đơn, ghi nhận thanh toán và quyết toán được tách thành từng phần để thuận tiện kiểm tra và bảo trì [1], [2].

**Bảng 26. Kiến trúc và tổ chức ứng dụng**

| Thành phần | Trách nhiệm | Phần áp dụng trong hệ thống |
| --- | --- | --- |
| Tiếp nhận và kiểm tra truy cập | Xác định điểm vào và điều kiện truy cập | Các khu vực quản trị, khách hàng và người thuê |
| Điều phối xử lý | Nhận đầu vào và điều phối phản hồi | Lập hóa đơn và tiếp nhận thanh toán |
| Xử lý nghiệp vụ | Tính tiền, kiểm soát cập nhật và xử lý các bước liên quan | Thu tiền và quyết toán trả phòng |
| Quản lý dữ liệu | Quan hệ và thuộc tính nghiệp vụ dữ liệu | Hợp đồng, hóa đơn và yêu cầu thuê |
| Hiển thị nội dung | Hiển thị biểu mẫu và trạng thái | Màn hình dành cho từng nhóm người dùng |
| Công việc theo lịch | Quét quá hạn và nhắc hạn | Kiểm tra quá hạn và gửi nhắc tự động |

### 3.2.1. Kiểm soát tính nhất quán dữ liệu

Các nghiệp vụ duyệt thuê, ghi nhận tiền, chuyển phòng và quyết toán được xử lý theo từng nhóm công việc liên quan. Nếu một bước không hợp lệ, nhóm thay đổi đó không được ghi dở dang. Khi có nhiều người cùng thao tác, hệ thống kiểm soát việc cập nhật cùng một phòng, hợp đồng hoặc hóa đơn. Khả năng xử lý đồng thời vẫn cần được kiểm thử trong môi trường phù hợp.

Bản xem trước hóa đơn được lưu tạm trong lần làm việc hiện tại và chỉ có hiệu lực trong thời gian cho phép. Khi xác nhận, hệ thống tính lại số tiền và đối chiếu với bản đã xem. Mã giao dịch được kiểm tra để tránh cộng tiền hai lần khi nhận lại cùng một thông báo thanh toán. Mỗi biên bản quyết toán và hồ sơ đối soát cũng chỉ được ghi nhận một lần cho đối tượng tương ứng.

### 3.2.2. Công thức hóa đơn và công nợ

Lượng điện = chỉ số điện mới − chỉ số điện cũ. Tiền điện = làm tròn(lượng điện × đơn giá điện). Nước được tính tương tự. Tổng hóa đơn tháng = tiền phòng theo hợp đồng + tiền điện + tiền nước + các phí dịch vụ đang hoạt động.

Số đã trả ròng = max(0, tổng đã thu − tổng đã hoàn). Với hóa đơn chưa vô hiệu, công nợ = max(0, tổng phải thu − tổng đã thu + tổng đã hoàn). Hóa đơn bị vô hiệu có công nợ bằng 0; việc vô hiệu không xóa lịch sử đã thu. Trạng thái được xác định lại từ công nợ, số đã thu và hạn thanh toán.

Ví dụ minh họa cách tính, không phải dữ liệu khảo sát: giá phòng 2.500.000 đồng; điện từ 100 đến 145 kWh với giá 4.000 đồng/kWh; nước từ 20 đến 24 m³ với giá 20.000 đồng/m³; phí cố định 100.000 đồng. Tổng phải thu là 2.860.000 đồng. Nếu đã thu 2.000.000 đồng và chưa hoàn, số còn nợ là 860.000 đồng.

### 3.2.3. Cơ chế bảo vệ dữ liệu đã thể hiện trong mã

**Bảng 27. Cơ chế bảo vệ dữ liệu đã thể hiện trong mã**

| Nội dung | Cơ chế hiện có | Phạm vi cần kiểm chứng |
| --- | --- | --- |
| Xác thực | Mã hóa một chiều mật khẩu và làm mới lần truy cập khi đăng nhập | Đăng nhập sai, đăng xuất và khôi phục mật khẩu |
| Phân quyền | Kiểm tra vai trò và người sở hữu thông tin | Gửi yêu cầu trực tiếp bằng tài khoản khác |
| Đầu vào | Kiểm tra thông tin trước khi xử lý | Giá trị vượt giới hạn, tệp không hợp lệ và thông tin nhập sai |
| Giấy tờ và chữ ký | Lưu riêng và kiểm tra quyền khi mở tài liệu | Giấy tờ không được mở qua khu vực công khai |
| Thanh toán | Xác minh thông báo xác nhận thanh toán và mã tham chiếu duy nhất | Chữ ký sai, giao dịch lặp, trả thừa, đến muộn |
| Lịch sử tài chính | Khóa ngoại hạn chế xóa; lưu hủy và đối soát | Phản hồi giao diện khi dữ liệu bị chặn xóa |

Hệ thống sử dụng công cụ của Laravel để kiểm tra thông tin người dùng nhập trước khi xử lý [3]. Kết quả thanh toán được kiểm tra tính xác thực theo cơ chế của PayOS [5]. Các biện pháp này cần được kết hợp với kiểm thử bảo mật và kiểm tra cấu hình khi triển khai.

## 3.3. Tổ chức giao diện theo vai trò

Giao diện quản trị sử dụng các bộ giao diện và công cụ định dạng để thống nhất cách trình bày biểu mẫu, bảng thông tin và thông báo. Các thành phần hỗ trợ tương tác giúp người dùng nhập liệu, chọn chức năng và nhận phản hồi trên màn hình. Nội dung hiển thị được lấy từ dữ liệu hệ thống và phù hợp với quyền của từng tài khoản [6].

Trang công khai ưu tiên tìm phòng và thông tin liên hệ. Cổng người thuê ưu tiên thủ tục đang dang dở, hợp đồng, hóa đơn và sự cố của tài khoản hiện tại. Các màn hình tài chính tổ chức theo các bước nhập liệu, xem trước và xác nhận, giúp người quản trị kiểm tra trước khi phát sinh công nợ.

## 3.4. Giao diện quản lý chi nhánh

Màn hình danh sách thể hiện tên chi nhánh, địa chỉ, số phòng và trạng thái hoạt động; các thao tác thêm, sửa và xóa được đặt theo từng bản ghi. Biểu mẫu thêm và sửa sử dụng chung nhóm thông tin cơ bản. Khi cập nhật trạng thái, người quản trị cần nhận biết tác động đến danh mục phòng công khai.

Quản trị viên mở danh sách chi nhánh để xem và cập nhật thông tin từng địa điểm.

[CẦN BỔ SUNG: Ảnh chụp màn hình quản lý chi nhánh từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.4.1. Kiểm thử chức năng

**Bảng 28. Kiểm thử quản lý chi nhánh**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-01.1 | Tạo chi nhánh hợp lệ. Nhập đủ tên và địa chỉ rồi lưu. | Chi nhánh xuất hiện trong danh sách. | Chưa thực hiện |
| KT-01.2 | Thiếu địa chỉ. Để trống địa chỉ rồi gửi biểu mẫu. | Hiển thị lỗi, không tạo bản ghi thiếu dữ liệu. | Chưa thực hiện |

## 3.5. Giao diện quản lý phòng và loại phòng

Danh sách phòng có bộ lọc theo chi nhánh và trạng thái, phân trang 15 bản ghi. Các thẻ phòng hoặc hàng dữ liệu thể hiện ảnh đại diện, số phòng, chi nhánh, diện tích, giá thuê và trạng thái. Trang chi tiết tập hợp lịch sử hợp đồng và dịch vụ gắn với phòng, giúp người quản trị kiểm tra trước khi chỉnh sửa.

Quản trị viên mở danh sách phòng trọ để tra cứu tình trạng phòng và cập nhật thông tin cho thuê.

[CẦN BỔ SUNG: Ảnh chụp màn hình quản lý phòng và loại phòng từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.5.1. Kiểm thử chức năng

**Bảng 29. Kiểm thử quản lý phòng và loại phòng**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-02.1 | Giữ chỗ khi sửa mô tả. Sửa mô tả phòng đang giữ chỗ có hợp đồng bản nháp. | Phòng vẫn ở trạng thái đang giữ chỗ. | Chưa thực hiện |
| KT-02.2 | Giảm sức chứa không hợp lệ. Đặt sức chứa thấp hơn số người trong hợp đồng. | Hệ thống từ chối và giữ dữ liệu trước đó. | Chưa thực hiện |

## 3.6. Giao diện quản lý khách thuê

Màn hình khách thuê hiển thị thông tin tài khoản và liên hệ, có ô tìm kiếm phía trên danh sách. Bộ lọc được thực hiện ở hệ thống nên vẫn tìm được khách ngoài trang hiện tại. Biểu mẫu tạo và sửa gồm tên, email, CCCD, điện thoại, địa chỉ, quê quán, ngày sinh và giới tính; không hiển thị mật khẩu đã băm.

Quản trị viên mở danh sách khách thuê để tìm kiếm, xem và cập nhật hồ sơ.

[CẦN BỔ SUNG: Ảnh chụp màn hình quản lý khách thuê từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.6.1. Kiểm thử chức năng

**Bảng 30. Kiểm thử quản lý khách thuê**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-03.1 | Tìm ngoài trang hiện tại. Tìm tên một người nằm ở trang dữ liệu sau. | Kết quả vẫn chứa người phù hợp. | Chưa thực hiện |
| KT-03.2 | Email bị trùng. Tạo khách bằng email đã tồn tại. | Báo lỗi và không tạo tài khoản thứ hai. | Chưa thực hiện |

## 3.7. Giao diện tra cứu phòng và đặt thuê trực tuyến

Trang công khai có bộ lọc và thẻ phòng; trang chi tiết cung cấp ảnh, giá, diện tích, sức chứa và thông tin chi nhánh. Mục Yêu cầu của tôi hiển thị trạng thái cùng bước cần hoàn tất. Sau khi được duyệt và đăng nhập lại, khách có thể tiếp tục thủ tục từ bảng điều khiển người thuê thay vì phải tìm lại đường dẫn cũ.

Khách hàng mở mục Yêu cầu của tôi để xem các yêu cầu đặt thuê đã gửi và theo dõi tình trạng xử lý.

[CẦN BỔ SUNG: Ảnh chụp màn hình tra cứu phòng và đặt thuê trực tuyến từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.7.1. Kiểm thử chức năng

**Bảng 31. Kiểm thử tra cứu phòng và đặt thuê trực tuyến**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-04.1 | Duyệt phòng còn trống. Quản trị viên duyệt yêu cầu chờ xử lý hợp lệ. | Có hợp đồng bản nháp và phòng đang giữ chỗ. | Chưa thực hiện |
| KT-04.2 | Xem yêu cầu người khác. Đổi mã yêu cầu sang mã của khách khác. | Bị từ chối truy cập. | Chưa thực hiện |

## 3.8. Giao diện quản lý hợp đồng và ký xác nhận

Danh sách hợp đồng phân biệt rõ nháp chưa hoàn tất, đang hoạt động và đã hủy. Trang chi tiết trình bày phòng, khách, thời hạn, giá thuê, cọc và lịch sử hóa đơn; quản trị viên có thể tải PDF hợp đồng. Màn hình ký đặt nội dung hợp đồng cạnh vùng chữ ký và hướng dẫn bước tiếp theo. Đây là cơ chế lưu ảnh chữ ký xác nhận, chưa có cơ sở kết luận là dịch vụ chữ ký số được chứng thực.

Quản trị viên mở danh sách hợp đồng để xem thông tin thuê và thực hiện các công việc liên quan.

[CẦN BỔ SUNG: Ảnh chụp màn hình quản lý hợp đồng và ký xác nhận từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.8.1. Kiểm thử chức năng

**Bảng 32. Kiểm thử quản lý hợp đồng và ký xác nhận**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-05.1 | Chữ ký giả định dạng. Gửi nội dung không phải ảnh PNG hợp lệ. | Từ chối, không đánh dấu đã ký. | Chưa thực hiện |
| KT-05.2 | Chuyển sang phòng không đủ chỗ. Chọn phòng có sức chứa thấp hơn số người. | Từ chối, hợp đồng cũ giữ nguyên. | Chưa thực hiện |

## 3.9. Giao diện lập hóa đơn và tính điện nước

Bảng lập hóa đơn hàng loạt gồm ô chọn phòng, chỉ số cũ và mới của điện nước, giá áp dụng và tổng tiền dự kiến. Trang xem trước tách các khoản phí để quản trị viên kiểm tra. Trang chi tiết hóa đơn của cả quản trị viên và người thuê dùng chỉ số cùng số tiền đã lưu, tránh làm thay đổi cách hiểu hóa đơn cũ khi biểu phí hiện tại đã đổi.

Quản trị viên mở chức năng lập hóa đơn hàng loạt, chọn kỳ thu tiền và các phòng cần lập hóa đơn.

[CẦN BỔ SUNG: Ảnh chụp màn hình lập hóa đơn và tính điện nước từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.9.1. Kiểm thử chức năng

**Bảng 33. Kiểm thử lập hóa đơn và tính điện nước**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-06.1 | Đơn giá đổi sau xem trước. Đổi biểu phí giữa xem trước và xác nhận. | Không ghi một phần; yêu cầu xem trước lại. | Chưa thực hiện |
| KT-06.2 | Chỉ số giảm. Nhập điện mới nhỏ hơn điện cũ. | Hiển thị lỗi, không tạo hóa đơn. | Chưa thực hiện |

## 3.10. Giao diện thu tiền và đối soát thanh toán

Chi tiết hóa đơn hiển thị tổng phải thu, đã thu, đã hoàn, số còn nợ và lịch sử thanh toán. Mục đối soát cung cấp trạng thái cần kiểm tra, thông tin giao dịch, lý do và chứng từ riêng tư. Trang quay về từ PayOS chỉ thông báo trạng thái đã xác nhận bởi hệ thống, tránh khẳng định đã thu khi chưa có thông báo xác nhận thanh toán hợp lệ.

Quản trị viên mở danh sách khoản thu cần đối soát để kiểm tra và ghi nhận cách xử lý.

[CẦN BỔ SUNG: Ảnh chụp màn hình thu tiền và đối soát thanh toán từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.10.1. Kiểm thử chức năng

**Bảng 34. Kiểm thử thu tiền và đối soát thanh toán**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-07.1 | Thông báo xác nhận thanh toán lặp. Gửi lại cùng một mã giao dịch hợp lệ. | Chỉ có một phiếu thu. | Chưa thực hiện |
| KT-07.2 | Mở trang báo thanh toán thành công bằng mã đơn chưa trả tiền. | Công nợ không thay đổi. | Chưa thực hiện |

## 3.11. Giao diện quyết toán trả phòng và hoàn cọc

Biểu mẫu quyết toán chia nhóm chỉ số điện nước, chi phí bổ sung, cọc đang giữ và nội dung bàn giao. Bản xem trước làm rõ nguồn công nợ và số cọc phân bổ. Trang biên bản thể hiện nghĩa vụ hoàn tách khỏi trạng thái đã hoàn; người thuê xem được thông tin quyết toán trong chi tiết hợp đồng của mình.

Từ hợp đồng đang có hiệu lực, quản trị viên chọn quyết toán trả phòng để chốt các khoản phải thu và tiền cọc.

[CẦN BỔ SUNG: Ảnh chụp màn hình quyết toán trả phòng và hoàn cọc từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.11.1. Kiểm thử chức năng

**Bảng 35. Kiểm thử quyết toán trả phòng và hoàn cọc**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-08.1 | Quyết toán hai lần. Gửi xác nhận lần hai cho hợp đồng đã chốt. | Từ chối, không tạo biên bản thứ hai. | Chưa thực hiện |
| KT-08.2 | Tháng đã lập hóa đơn. Quyết toán tháng đã có hóa đơn tiền thuê hàng tháng. | Không tính lại tiền phòng và phí cố định. | Chưa thực hiện |

## 3.12. Giao diện quản lý báo cáo sự cố

Danh sách phiếu thể hiện tiêu đề, phòng, người gửi, mức ưu tiên và trạng thái. Màn hình người thuê tập trung vào việc gửi và theo dõi; màn hình quản trị tập trung vào phản hồi và cập nhật tiến độ. Chi tiết phiếu đặt nội dung mô tả và ảnh cạnh thông tin hợp đồng để tránh xử lý nhầm phòng.

Quản trị viên mở danh sách sự cố để xem yêu cầu hỗ trợ và cập nhật tiến độ giải quyết.

[CẦN BỔ SUNG: Ảnh chụp màn hình quản lý báo cáo sự cố từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.12.1. Kiểm thử chức năng

**Bảng 36. Kiểm thử quản lý báo cáo sự cố**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-09.1 | Không có hợp đồng đang có hiệu lực. Người thuê không có hợp đồng đang có hiệu lực gửi phiếu. | Bị từ chối tạo phiếu. | Chưa thực hiện |
| KT-09.2 | Hoàn thành xử lý. Quản trị viên chuyển phiếu sang đã hoàn thành. | Trạng thái và thời điểm xử lý được lưu. | Chưa thực hiện |

## 3.13. Giao diện quản lý thông báo và nhắc hạn

Khu quản trị có danh sách thông báo, biểu mẫu soạn và trang cấu hình nhắc hạn. Người dùng mở biểu tượng thông báo để xem nội dung và đánh dấu đã đọc. Đường dẫn trong thông báo đặt phòng được kiểm tra quyền sở hữu trước khi mở; trạng thái không còn phù hợp phải có thông điệp rõ để khách biết bước tiếp theo.

Quản trị viên mở phần nhắc hạn để thiết lập thời điểm nhắc thanh toán và nhắc hợp đồng sắp kết thúc.

[CẦN BỔ SUNG: Ảnh chụp màn hình quản lý thông báo và nhắc hạn từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.13.1. Kiểm thử chức năng

**Bảng 37. Kiểm thử quản lý thông báo và nhắc hạn**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-10.1 | Chống nhắc trùng. Chạy dịch vụ hai lần trong cùng chu kỳ. | Không tạo thêm thông báo trùng. | Chưa thực hiện |
| KT-10.2 | Hóa đơn đã trả. Chạy nhắc với hóa đơn không còn nợ. | Không tạo nhắc nợ cho hóa đơn đó. | Chưa thực hiện |

## 3.14. Giao diện cài đặt hệ thống

Trang cài đặt chia thành các mục chung, tài chính, thông báo và tài khoản. Mỗi mục hiển thị các thông tin tương ứng, thông báo lỗi nằm gần dữ liệu nhập. Thao tác thay đổi mật khẩu chỉ thực hiện khi người dùng nhập mật khẩu mới; trường trống không được hiểu là xóa mật khẩu hiện có.

Quản trị viên mở phần cài đặt để cập nhật thông tin đơn vị, hạn thanh toán và các lựa chọn thông báo.

[CẦN BỔ SUNG: Ảnh chụp màn hình cài đặt hệ thống từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.14.1. Kiểm thử chức năng

**Bảng 38. Kiểm thử cài đặt hệ thống**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-11.1 | Số ngày đến hạn hóa đơn không hợp lệ. Nhập 0 hoặc 61 ngày. | Từ chối giá trị ngoài khoảng. | Chưa thực hiện |
| KT-11.2 | Mật khẩu không khớp. Nhập xác nhận khác mật khẩu mới. | Báo lỗi và không đổi mật khẩu. | Chưa thực hiện |

## 3.15. Giao diện tổng quan và báo cáo thu chi

Bảng tổng quan dùng thẻ số liệu, biểu đồ theo tháng và các danh sách gần đây. Trang báo cáo có bộ lọc ngày và chi nhánh, tổng các nhóm tiền và bảng giao dịch chi tiết. Các khoản hủy chi phí vẫn có dấu vết nhưng bị loại khỏi tổng hợp đang có hiệu lực; nút xuất dữ liệu cho phép mang bảng thu chi sang phần mềm bảng tính.

Quản trị viên mở báo cáo thu chi, chọn thời gian và chi nhánh để xem các khoản thu, chi và hoàn tiền.

[CẦN BỔ SUNG: Ảnh chụp màn hình tổng quan và báo cáo thu chi từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.15.1. Kiểm thử chức năng

**Bảng 39. Kiểm thử tổng quan và báo cáo thu chi**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-12.1 | Cọc không thành tiền thuê. Lọc kỳ có thu cọc và chuyển cọc. | Cọc tách riêng, chuyển cọc không cộng thu mới. | Chưa thực hiện |
| KT-12.2 | Hủy chi phí. Hủy một khoản chi có lý do. | Giữ lịch sử, loại khoản đó khỏi tổng chi hiệu lực. | Chưa thực hiện |

## 3.16. Giao diện đăng ký đăng nhập và phân quyền

Màn hình đăng nhập cung cấp email, mật khẩu, lựa chọn ghi nhớ và liên kết khôi phục mật khẩu. Màn hình đăng ký thu thập họ tên, email, điện thoại và mật khẩu theo biểu mẫu hiện có. Thông báo lỗi cần xác định trường sai và giữ dữ liệu được phép nhập lại; mật khẩu không được đưa vào đường dẫn hoặc nội dung báo cáo.

Người dùng mở trang đăng nhập, nhập email và mật khẩu để vào khu vực được cấp quyền.

[CẦN BỔ SUNG: Ảnh chụp màn hình đăng ký đăng nhập và phân quyền từ ứng dụng chạy với dữ liệu đã ẩn danh.]

### 3.16.1. Kiểm thử chức năng

**Bảng 40. Kiểm thử đăng ký đăng nhập và phân quyền**

| Mã | Tình huống và bước thực hiện | Kết quả mong đợi | Thực tế |
| --- | --- | --- | --- |
| KT-13.1 | Sai mật khẩu. Đăng nhập bằng mật khẩu không khớp. | Không đăng nhập được. | Chưa thực hiện |
| KT-13.2 | Truy cập sai quyền. Người thuê thử mở trang quản lý tài chính của quản trị viên. | Bị từ chối ở hệ thống. | Chưa thực hiện |

## 3.17. Kế hoạch và phạm vi kiểm thử

Các tệp kiểm thử hiện có bao gồm đặt thuê phòng, tìm phòng, kiểm tra các tình huống phát sinh trong quá trình thuê, thu chi và tài khoản. Nội dung kiểm tra tập trung vào quyền xem thông tin, tiền cọc, thanh toán bị gửi lặp, quyết toán và báo cáo. Các nhóm này chưa được chạy trong lần cập nhật báo cáo. Trước khi thực hiện, cần chuẩn bị cơ sở dữ liệu kiểm thử riêng để tránh ảnh hưởng dữ liệu đang sử dụng.

**Bảng 41. Kế hoạch và phạm vi kiểm thử**

| Nhóm kiểm thử | Phạm vi tiêu biểu | Trạng thái thực thi |
| --- | --- | --- |
| Đặt thuê phòng | Gửi, duyệt, từ chối, tải giấy tờ, ký | Chưa thực hiện |
| Tìm phòng công khai | Phòng công khai, bộ lọc, chi nhánh ngừng hoạt động | Chưa thực hiện |
| Các tình huống trong quá trình thuê | Quyền dữ liệu, thông báo xác nhận thanh toán, lịch sử thuê và chuyển phòng | Chưa thực hiện |
| Vận hành và thu chi | Hóa đơn hàng loạt, nhắc hạn, hoàn tiền, quyết toán và báo cáo | Chưa thực hiện |

Việc kiểm thử cần sử dụng cơ sở dữ liệu và nơi lưu tệp riêng, cùng dữ liệu mẫu đã ẩn danh. Thanh toán và thông báo phải được thử trong môi trường giả lập. Sau mỗi lần kiểm tra, cần ghi ngày thực hiện, phiên bản ứng dụng, số trường hợp đã kiểm tra, số đạt, số lỗi và hình ảnh minh chứng. Chỉ cập nhật cột kết quả thực tế sau khi đã thực hiện.

### 3.17.1. Ca kiểm thử tích hợp cần ưu tiên

**Bảng 42. Ca kiểm thử tích hợp cần ưu tiên**

| Luồng | Điều kiện cần kiểm tra | Kết quả mong đợi |
| --- | --- | --- |
| Đặt thuê hoàn chỉnh | Duyệt, giấy tờ, chữ ký, đủ cọc và còn thời gian giữ | Hợp đồng đang có hiệu lực, phòng đang cho thuê, một phiếu thu |
| Cạnh tranh giữ phòng | Hai yêu cầu được duyệt gần như đồng thời | Chỉ một yêu cầu chiếm được phòng |
| Thanh toán đến muộn | Yêu cầu đã hết hạn, thông báo xác nhận thanh toán hợp lệ đến sau | Giữ phiếu thu để đối soát, không mở lại hợp đồng |
| Hóa đơn hàng loạt | Một dòng bị trùng kỳ hoặc giá đã đổi | Không ghi dở một phần của lô |
| Quyết toán rồi thu nợ | Chốt phòng nhưng vẫn còn công nợ | Phòng được giải phóng, người thuê vẫn xem và trả nợ |
| Tài liệu riêng tư | Khách khác mở đường dẫn giấy tờ hoặc chữ ký | Bị từ chối, không trả nội dung tệp |

### 3.17.2. Kiểm thử giao diện và hiệu năng

Kiểm thử giao diện cần bao gồm tìm kiếm qua nhiều trang, dữ liệu trống, thông tin nhập không hợp lệ, thao tác quay lại từ bản xem trước, màn hình nhỏ và biểu mẫu dài. Ảnh minh chứng phải được chụp trực tiếp từ ứng dụng, che dữ liệu cá nhân và gắn với ca kiểm thử cụ thể.

Chưa có phép đo tải hoặc thời gian phản hồi cho phiên bản hiện tại. Kế hoạch đo cần ghi số phòng, số hợp đồng, số hóa đơn, số người truy cập cùng lúc và cấu hình hệ thống; chọn các thao tác danh mục phòng, bảng tổng quan, tìm khách, lập hóa đơn và lọc báo cáo. Kết quả cần ghi thời gian phản hồi thường gặp, thời gian của nhóm thao tác chậm, tỷ lệ lỗi và điều kiện đo.

## 3.18. Đánh giá và các điểm cần hoàn thiện

Mã nguồn thể hiện chuỗi nghiệp vụ từ tìm phòng đến đặt thuê, ký xác nhận, thu cọc, lập hóa đơn, xử lý sự cố và trả phòng. Các khoản thu và hoàn được lưu tách để bảo toàn lịch sử; các bước xác nhận tài chính có kiểm tra lại dữ liệu. Những kết quả này phản ánh phạm vi triển khai quan sát được trong mã, chưa thay thế kết quả nghiệm thu thực tế.

Một số điểm cần tiếp tục hoàn thiện gồm màn hình quản trị loại phòng và dịch vụ nếu cần vận hành trực tiếp; kiểm soát hiển thị thông báo nháp; phản hồi rõ khi thao tác xóa không được phép do thông tin còn liên quan đến hợp đồng hoặc hóa đơn; quy trình buộc đổi mật khẩu được cấp ban đầu; và thống nhất ý nghĩa chỉ tiêu tiền trên bảng tổng quan với báo cáo theo ngày thực thu. Các cấu hình thuế và phạt chậm chưa tham gia công thức hóa đơn hiện tại.

# KẾT LUẬN

## 1. Kết quả đạt được

Đề tài xây dựng cấu trúc quản lý phòng trọ cho một đơn vị có nhiều chi nhánh, kết nối khách hàng, người thuê và quản trị viên trong cùng một ứng dụng. Các nhóm dữ liệu chính bao gồm phòng, hồ sơ khách, hợp đồng, yêu cầu đặt thuê, hóa đơn, phiếu thu, đối soát và quyết toán. Những quy tắc quan trọng được đặt ở hệ thống nhằm kiểm tra sức chứa, trạng thái thuê, số dư và điều kiện hoàn tất thủ tục.

Báo cáo đã hệ thống hóa nghiệp vụ và thiết kế theo từng nhóm chức năng, trình bày các quan hệ dữ liệu, ca sử dụng, luồng tuần tự và kế hoạch kiểm thử. Các khẳng định về chức năng được giới hạn theo mã nguồn đã đọc; các chỉ tiêu thực nghiệm chỉ được bổ sung sau khi có kết quả kiểm chứng.

## 2. Hạn chế

Chưa có kết quả chạy bộ kiểm thử, đo hiệu năng và ảnh giao diện nghiệm thu trong bộ minh chứng của lần rà soát này. Một số nhóm cấu hình hoặc dữ liệu đã có trong cơ sở dữ liệu nhưng thiếu màn hình quản trị riêng. Cơ chế chữ ký hiện lưu ảnh xác nhận; tích hợp hoàn tiền hiện ghi nhận chứng từ, chưa thực hiện chuyển tiền tự động.

## 3. Hướng phát triển

Các hướng tiếp theo là hoàn thiện các điểm còn thiếu trong quy trình vận hành, bổ sung báo cáo công nợ và đối chiếu tiền theo cùng cơ sở thời gian, mở rộng kiểm thử đồng thời và đo tải trên dữ liệu phù hợp. Khi nhu cầu có bằng chứng rõ, có thể nghiên cứu thêm dịch vụ ký số, phương thức thông báo ngoài hệ thống hoặc tích hợp hoàn tiền; mỗi tích hợp phải có cơ chế đối soát, kiểm soát quyền và nhật ký tương ứng.

# TÀI LIỆU THAM KHẢO

[1] Laravel. Laravel 10 Documentation. https://laravel.com/docs/10.x. Truy cập ngày 23/11/2026.

[2] Laravel. Eloquent Getting Started, Laravel 10. https://laravel.com/docs/10.x/eloquent. Truy cập ngày 23/11/2026.

[3] Laravel. Validation, Laravel 10. https://laravel.com/docs/10.x/validation. Truy cập ngày 23/11/2026.

[4] Spatie. Laravel Permission v6 Introduction. https://spatie.be/docs/laravel-permission/v6/introduction. Truy cập ngày 23/11/2026.

[5] PayOS. Webhook thông tin thanh toán. https://payos.vn/docs/du-lieu-tra-ve/webhook/. Truy cập ngày 23/11/2026.

[6] Tailwind Labs. Tailwind CSS v3 Installation. https://v3.tailwindcss.com/docs/installation. Truy cập ngày 23/11/2026.

# PHỤ LỤC ĐỐI CHIẾU MÃ NGUỒN

Mốc mã nguồn đối chiếu: commit f200728 và các thay đổi đang có trong workspace ngày 23/11/2026. Bảng sau dùng để tìm lại nguồn của các mô tả nghiệp vụ; việc có tệp nguồn không đồng nghĩa chức năng đã vượt qua kiểm thử thực thi.

**Bảng 43. Phụ lục đối chiếu mã nguồn**

| Mục | Nội dung | Nguồn chính |
| --- | --- | --- |
| 2.2 | Quản lý chi nhánh | app/Http/Controllers/Admin/HouseController.php |
| 2.3 | Quản lý phòng và loại phòng | app/Http/Controllers/Admin/RoomController.php |
| 2.4 | Quản lý khách thuê | app/Http/Controllers/Admin/TenantController.php |
| 2.5 | Tra cứu phòng và đặt thuê trực tuyến | app/Services/Booking/BookingApprovalService.php |
| 2.6 | Quản lý hợp đồng và ký xác nhận | app/Http/Controllers/Admin/ContractController.php |
| 2.7 | Lập hóa đơn và tính điện nước | app/Services/InvoiceCalculationService.php |
| 2.8 | Thu tiền và đối soát thanh toán | app/Services/InvoicePaymentService.php |
| 2.9 | Quyết toán trả phòng và hoàn cọc | app/Services/ContractSettlementService.php |
| 2.10 | Quản lý báo cáo sự cố | app/Http/Controllers/Tenant/MaintenanceTicketController.php |
| 2.11 | Quản lý thông báo và nhắc hạn | app/Services/RentalReminderService.php |
| 2.12 | Cài đặt hệ thống | app/Http/Controllers/Admin/SettingController.php |
| 2.13 | Tổng quan và báo cáo thu chi | app/Services/FinanceReportService.php |
| 2.14 | Đăng ký đăng nhập và phân quyền | app/Http/Controllers/Auth/AuthenticatedSessionController.php |
