function CheckAddSnack() {
	var snackId = document.getElementById("snackId");
	var name = document.getElementById("name");
	var unitPrice = document.getElementById("unitPrice");
	var unitsInStock = document.getElementById("unitsInStock");

	// 간식 아이디 체크
	if (snackId.value.length == 0) {
		alert("간식 코드를 입력하세요");
		snackId.focus();
		return false;
	}

	// 간식명 체크
	if (name.value.length < 2 || name.value.length > 20) {
		alert("[간식명]\n최소 2자에서 최대 20자까지 입력하세요");
		name.focus();
		return false;
	}

	// 간식 가격 체크
	if (unitPrice.value.length == 0 || isNaN(unitPrice.value)) {
		alert("[가격]\n숫자만 입력하세요");
		unitPrice.focus();
		return false;
	}

	if (unitPrice.value < 0) {
		alert("[가격]\n음수는 입력할 수 없습니다");
		unitPrice.focus();
		return false;
	}

	// 재고 수 체크
	if (isNaN(unitsInStock.value)) {
		alert("[재고 수]\n숫자만 입력하세요");
		unitsInStock.focus();
		return false;
	}

	document.newSnack.submit();
}
