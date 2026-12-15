Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363872;
	b=hs7Q4q53erIGXp+oAymGkH72q80ke4aut1HcmW/DMtpIh9WYDV+kaEeeYTL2dzyeIeR7
	 SRE0MMLreZOadHE8c7E5ADIy52YHCmGGnXDKDUKIrCJrnS46ZAa5crPqP2ndQymo3mYGW
	 hNFsZZ1jUPxJrF268fOYkQnFLwW0Mn0weNIjzdTzIhmXHNuCpsnSn9aQrBr2QHCMmp0oP
	 WbIxAh0hYygkWH8eHAJREc51KSMdSlNm4BL0mZoS4jwmOdnCCTsavrlyOPtaoKrVDyain
	 jiMpcFPJ7mMqRlgrUoCSJX2UfWxpjYJyUnNjVzvDIlTy6pNiH3/T+RHOzdEnneoQxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
	b=QUSrJPumsoPhkMwRo5gIT54NUNhpYnOfWdk7X1xkooEsE2UymUdP6yfASfi4cYxIlaCU
	 2tJGOAdfPPOi8LcDEebOKhygzIJF7MOH0J73rIFhcRpZFXzBZQS4YUbccS3gVWVydnw9v
	 KFuF0zA4O0HcWveh32p+YRSAJVJ6EJ40LK4r8u7u/trysdam1qPvFP/+WFilb+RQyqzQ8
	 8Zrmj7GPcCGx7PZJQV/o2qCEdrcGX5plSGUH+JOPG+nRN8MytlaB9TOliUvOwy5jjbSH/
	 eRwGkyE2fjqhX/lAJx6dXUBHQd2Dej9Q/g6l8fG9c0xx7olyrhn/CtlUORuzmMJnRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C9j+D5ui;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CED960A2638
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CED960A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C9j+D5ui
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10646795e9.0
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363871; x=1797968671; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=C9j+D5uiIEzx1CZmqyOid3z8r9kAX/TuGOIfRR02sRhP1e++zVQfOh574z38jaieQd
         /xUFXFXg0hJl5NUkzCIyiTmVZWWdaD/DOAmHEnLzxpeVY15QMHs1mTVbACG8pzfm+f8c
         QFBll/F4DCo+gYBBMRxYm5WPYM2PEePpwVc7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363871; x=1797968671;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=x+6du0iRTjP9Xf40M5Lgiyb4rvhp+6QAc0hbXJVxxnDxEWznotOrfA8Z6Zdv+TviHq
         lzeEIJg/da9/JYbo2Cu+OsmPZPC7aU4OAXzJ0klNHXcSfHrwKTFvFMtXTrrVpDpH6Pmz
         kaaAWJsmmTi6wOuAWs4NWq3cyd/MFzYjS65Vsvz79LL7yQbK0fGDXfjf8DzvtEK9NCca
         CK+kxBjd/cocXBSC9hDilvRcGlkxasO+Jy/PAe7VRI97zRmeMXwG+MUVNnXUB7UoTJyC
         oyeM03BON6Udq3gyBiZfPSMNfzNbHKFmuNTkLaZdSfqVqJRJG/YVmVP0P1CG2r+e0mfb
         SE3Q==
X-Forwarded-Encrypted: i=1; AL+hErEaoeqmbGK+whMeqKwcUY04tyi5DQf5rF1Urxbf/CNUxDyY9SYQ8gSN4bvvI1dbzJEl7TfoMZo=@lists.linux.dev
X-Gm-Message-State: AB4q+uF8ylBlY0Ab2EaCp4YBnyLlZx5Pbd1Jf4Q36OoGxwWlhCGhC1S4
	PXBqMNp75otJyzfYGfYNsrhpOmN//UbdrT/YvYlkqYk6GvBXSkcoF0XeKxy6BfZr9lo=
X-Gm-Gg: AZFdTZdplKWN1yN0u9bx+WXeOxoznXFLKVhdMwyCpDg8eTN/PGFfYWMasOoVS7bAXsW
	+QUi9qCOoMC8WVWZbqH5jvBnvS7FeCHJcBOY3vx0qqyHQbWKKPsb9xgSnGVWynZ5M+ExXvHw5FG
	AtODWo0yEU2KCGeQI2i1EqqZM885xQoCNIblTlg8P47f18VxQNAUAUpU+zipDpm+uoSeGufVdIo
	+JGQByHAXU899Ykb3eUfg1OVAMv91B0SVwuRKWdr2oFuOFSXvlJz9xv22q52GyuAtJFk0eF7Lt/
	z1R/baQ603+XR819PBXCgU+RMplXCoWXBHkWm1OTsXhtLMeVGWI03PLywoJgIJpM5Y9F+kOMywI
	DOU4YZuauvmo1L0B7uXcxqrOCMiTBnUEJk1orIl+3aRZ/cuUXNKNQv22bskWafe+kEL7qZlg3LM
	U3EeLU1plRn3qL0w41zIGYagAiDB6k9AraLEM4wDoi32Qf9fONeDbI4FJEnrz9BlweAN0roEVow
	OoVnpMpp0/5NGAyt393xkS/FcukjLi9L51+LmITK1jMcY3RGFVra1TRFc0w2K960rJpppfYygWs
	N316fk8fq3GMKKSOEb2uQehOibzKO7+XPmW+32GP2fvegm4Bgdy+B57edvEVfv7Lbu/wCfNtSGx
	TZLlxQ10iPq97dxNUf0tOLSg5D5DPl5nFgM993iENCaE/eHF79Gt2WgNOGOmpZK8joUNSEJLLrn
	7pM4d+d0fSEmT/Pmhm7yiDiZBZI6/W/yp4cwM48Xr2X0eCQGj6fnZTon22wPKaQz/MZTkV+ZCeg
	YiTCk+rd95QPTJrsxZ7K32lzXIVHV6L2bx2f/x82ywQcA==
X-Received: by 2002:a05:600c:c166:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd936b5204mr349475e9.7.1797363871012;
        Tue, 15 Dec 2026 11:44:31 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm587243f8f.6.2026.12.15.11.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:30 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:28 +0000
From: Chris Down <chris@chrisdown.name>
To: Willem de Bruijn <willemb@google.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
 john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <willemb.3797069e8d1fa@google.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <willemb.3797069e8d1fa@google.com>
Message-ID: <ayGYnLglOcwY05Jo@chrisdown.name>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Willem,

Willem de Bruijn writes:
>Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
>in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
>Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
>prefix).

Sure, will do all of those in v3, and sorry about the missing prefix. It
will be for net-next, since 0d97bae9abbe ("netconsole: register one
console per target") isn't in net.

Thanks!

Chris
