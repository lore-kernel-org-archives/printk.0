Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798074;
	b=5YgDekPhyOeom6vwf6czma1FaDFlxDKN+LvTdMmnHeYxtc7MnnD+SW7ZOYyaR11BJjST
	 Od/jnTnTlVcrhvAbWbZb0dIVi/g2qXGRAtrj/UerDc3Non2pdvNsLSWj+rFteMeg8tT8Y
	 rGp6x/A49exAKvL5z2IcJ4b1Nw088KpS+gNbbHFxwY7csY8dk1SE48hJ8KUATWUO4voTR
	 bAHsyKQwTLSCYylUZmqf5iEM3mhwZWjHXshkUr8c0eh+8cDNbnHyZNKMKrq6Q1hTOcNaE
	 2GTurpfSRUNfd8mgCbZ3L0D4cRcPVCMg6k28vvjBZkZAi8vgXlOZZN2ihyiPlNk9JnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=XPfFOWAm2IyQtBwYdeByzlll8DstVR093j4st6jxHKU=;
	b=cPVazxQCFUtbCAppJqHFfNSsZrZA1LX6x2EOGHp0KHdTESZwDksD5WV6sVr9SJ+Aye5+
	 c3ClzanZaclx9n2Jc4Sb+KMhLpCF6wh5CAC3kWyxyaoRQR6gMnLrIzclfP+DR625/jY3n
	 1nE2DbzdRgdLUwd/9+9K4gLQNqOHXbTtEmhLAGGfC2y5x0c1BXmQndQYqR5K7pLbi4sC5
	 nENsetgprz07JVMkBTqYLFhHcukg9UOIddvmXYJiffc3Y3Wb9WvRyenGhEh88Y7o8E+YZ
	 cNg7JvBRdgK0bge4gaEqzMtmj62X5DgVuCDAyqxsKwlocBg2iwP8uR7vWO+JdxHRvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AtfF+8eM;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F912606A32F
	for <printk@lists.linux.dev>; Sun, 20 Dec 2026 20:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F912606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AtfF+8eM
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2689801f8f.0
        for <printk@lists.linux.dev>; Sun, 20 Dec 2026 12:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797798073; x=1798402873; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XPfFOWAm2IyQtBwYdeByzlll8DstVR093j4st6jxHKU=;
        b=AtfF+8eM6Hgj6JSHBs0lkK3BEIgU+kVsy538cMKPxH1wAJEAgPWW1V0hM2CmK43OpD
         sQnhVx2tPbUB09HN8W59ukpFU4NpyOZ9O6d66s8ndCdtHPNJg4pBB9jJ54j1DbyfPM0w
         AvZxvaiTz1IwYUaayd2edJQwOpwv90SuVkhxU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798073; x=1798402873;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPfFOWAm2IyQtBwYdeByzlll8DstVR093j4st6jxHKU=;
        b=Hi7sMTJBzM7Xwb7oAOSCi+I2MymO0Iwi51PnrtQqo0Y1Mq7hRdBxXCsj2TT64VZ7dy
         iN2GSsLAvuPZTvBa78Oy5ZrUcF6DTN7mMYQciKi8tmGRkL0cT3TcsZndtHr7nuJc3wmO
         xjVc5ZTEF8qQhOa0ktA9jWrszAkU9ng4ButjJNs7jdVp1lisXBKHB8qTBSUKWGjMcWpD
         TXl0rvdSl9J4vmpPsvZUUjDXiZ5MN6sCUlyzqWxsC4MwqmU3Ky+qJjZcmiYdaz6sfJY/
         Ll6H2toEf16UopKX6XLK7tvEYaLVETmziUe6pX+x0o05OVfAAxvxrKQihorwGIeTduri
         6g/Q==
X-Forwarded-Encrypted: i=1; AL+hErEjuLOU8SRDODaxvq5c9q6FD1tzMM19EeapfKWferdT0RomRCt/NTR85tWThkDANh+UaAzOUS4=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1a2aEKqFWXxhrQHkpdA67rVE1ILUpo1u9aXCh1Ut+zL43DHh4
	op2OhmMfIHRgE5ilPg2/aGgZvlA5UAlKamLKZvpKMtiuWnonDsupmjHqvJTYOQ7RUoU=
X-Gm-Gg: AZFdTZcpZYvbLo77bAqy/wK9Wqq6rj+sjaaKdcejewKV/4fz4lf9dqcJBZWD0DXDkHI
	lZ99HjVaQ6vsSnIGhmoNbz5T5+/Gv/+H2WWtPynRiNUUsmFqNz5IXO+j4By7Rkga0bb5CBwT8nY
	SKSG8bpRjVcpg1XFBRjgFp1Jzks3Dio9urWkPhaHDYaloplETt7ymcRXvyWmTxFyN84kEmgReug
	WKQPJfJS0rRfBMAhCyRMRRvcEQ6Of/AaIq16Rh6rELi5DrwTqKpJ8EVgxeH8MQMM5VfPXlbHIxc
	yiBqmWqpcayvCJPJcLhCOEuMicp2WjZSllIlHvg8jmp6X286l48QhLEl7JdlEtk6CVs5pdvskOW
	wM6U8fTWyq7hkGfwNwXXaZ8ZkzX6/ijNiSuBDnwVOL3biG6eHXQKACZa+8WcQldMYYQ/j8cBnKh
	ellcGXTQV5Gn71h1CKLXNWfUujVgqpDjusStOVl9W0kJk1bKUAfY9OncTAxs/TReXoyM/b0Xxgx
	iYzrVK4pVscA92A28gFMC6fmhZzBvx6t1iUKXCGV/JnVKTGVJK2qS/eQ62ahCznf+ymfv0+NH7z
	08s6BvzEXmD3AI2Nc5tE3yHy4I+IFjME8QMuMB3A2/K5REo6/+mS/Wr2P4hcgGXVwONsB8avjWA
	h1D/JjdrYIv6KaSrwSHqGrk3p5CdRlBCJMeJKGw68lOzZZCHvk+w7ts3AhMd+dZfs2HHzNgm2qK
	TLFT9PtLWEYx8xsVI66YlsI1IYjFGe6+gyn2yzb7Sj1SN4IrD4NKFndwP/Fojz4TFP0Fwta5XTT
	SR4JBM08njCpF/4BOFxKXec8mkAeodmkOJ3LmbPqsw=
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr8256337f8f.22.1797798072860;
        Sun, 20 Dec 2026 12:21:12 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm11149063f8f.30.2026.12.20.12.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:21:11 -0800 (PST)
Date: Sun, 20 Dec 2026 12:21:09 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
	senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
	andriy.shevchenko@intel.com, gregkh@linuxfoundation.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2] proc: consoles: Stop repeating the last console when
 the list changes between reads
Message-ID: <ayg4tXP6F8m2lduv@chrisdown.name>
References: <16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name>
 <sashiko-outbox-257490@kernel.org>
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
In-Reply-To: <sashiko-outbox-257490@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Can reassigning console_first()->list_id here cause an in-progress
>/proc/consoles reader to skip a console that remained registered throughout
>the read?

Yes, that can happen. It needs the preferred console to change twice
between the same two reads so it's pretty unlikely, but easy to fix.

>  Fixes: 23308ba54dcd ("console: add /proc/consoles")

Sure, why not.
