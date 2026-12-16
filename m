Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413816;
	b=M03PtC3GtAiZEiXkCK8NMmbwnTlnnYJfBW1fIYtqfQXecHD4sREoHOzFP76tZ9TcIITY
	 x/yDDKeGVtff33nG/KFYh4jbCSHjgKdQzmORmLCE28kTqrFEQ5zumYbrk2/3Wb8liqwtc
	 uiuRclcts8DELC5QHoOVmZecUjNiWUVV21IZ4A6sXZklyfMLamUqC0R/lnI4P9T8hAtKA
	 mQc1HWNpHoMC8+ZK4opNgwYEJQP4oBhwDbwE88SnCHvO1wel3Ma+OwE6rx5v6TlJg9jK/
	 otdNTYoTP0Z0wrSeTeDsz8+pdluRgDpHDe6gTCkak7fvnQOPplvFh4sLikUDT+KWspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
	b=Sz9milzDlb0paK4DyAwKLipLwziyx9fAQX9aUh9TLgh9nsM5E63LoaAmZLfP7DW8W6Kz
	 a9doYqI58KU4ZLkOxwegVTof84VobbDqCHL4mT6cgZLv5c5apFfIsIrdPT1LdZ2DlaS/9
	 ur3fo19basyJdvnE3QcFjaseVYYvbCFTU61Z0xWmEx9vqEcbtADP3dx8BswNKbxwzoDXd
	 ir3ksbIplXCJcSZyjuRJjdoVeSYUleftqPn7jhSG5QdYxUrq1QvqHHkSGcnBEFp4X8vkx
	 AY74j3s0AvfEz6nJ5z40YFKQRNz8mL/q7HHaHbQpXj+KfLECZpchFKd05of6WXRYB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Du4UkiVr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E55606A324
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E55606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Du4UkiVr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1426323f8f.1
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797413814; x=1798018614; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=Du4UkiVrxD596s2ZTriBAv0R85aFvoYPotjve3RB+j6s8JFtG+7JnSzdIedVg/jwTo
         VjgGh7g6IfUAR5OeQnXq60RRsTZfw5RXL3oSazL+mESoCwaODrx0kmm1eZcec/qCcrNR
         UwhQnlDo3c0fh0Grs2Z4gGeJjLjxDmIsV4yKE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413814; x=1798018614;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=nIbKhqXI5q6A/jRn4KQu8ev0ZEFaH1eFLF7hkA53L7f6F7CitsqCmwtHavqn9HeJLC
         9ki+J1iBOS36yUZORvgDQBU3wU8bZnEpd1SItfUtBxUxV5npbQUD3P20m8n5yk33GVGI
         AAtUu0SaKbKxGAWBgIQBil+iPf2rXlyERMzT2qLgAhFE3RgDIIAu4j+IQAy3RFQs+id4
         O18hpTMKGa9xd77P5i3l+uOH3+DsXLleDfZa+beeq7loNhpeXK5FQx1p6ZZivNSoYy73
         6B3Eg11cwuE5E+G7f7eUGl+RWWxGOADFlshbSFxpE7XEMI2yIImPE4u/gKCTLev1iGHm
         VcDg==
X-Forwarded-Encrypted: i=1; AL+hErHiOS3/DpXejRvW7LPSOzVvEns7JD2moXwrCKiI9ynwbQ40uD8xntSy+wOUL3KxM8Y4JaS7ioU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHCXUvPmz+CcE6WCDdaelSBLfC92qcyLkzjnq5XSEhi8wZEVjZO
	7WY/+ab2cCu1YcGQerm9f05cHiUeOmqLEEaGPziaH8KGO4pjuI9Hm/MkNZePN2/By24=
X-Gm-Gg: AZFdTZf1s8HE22Dc6iQ1J/ztMpK3zvS3TMb38OeAUyiaUwzI6Dv57hUiCQTKPNnWEy4
	HtR15lPmAsh6NY2dliSibmj5sLJDh4Xe/o6C1aSA3FEYnSX2KCF9dL2/Zt57Lcon4LYeXjvv1Dn
	n8JsO/Qph9L3fFUYnD/McST6ibncqeghmMQ6ggNlVXCT7H2A1gMOi6aA9losYQf0VyMBVS8MyCD
	0RDfG91YJW3HgDNQ460u0UVg4tIltvv0VNrd6UPfzkrW9ON1gcFh1grkP6BC4HPwhFIZd/Jbmdd
	EqBPxJ5wkXZMyq+lPo1LHYzsEw43w9sinEMpQ6B0OpdjxcRv14AGT51HCed/zRBI/nE2XFUciW3
	lsQIDsk6JbOqpA+ZnPnkINraeRG1FjE3cw+6fUHyDqXqj6eqx8cAelKkC4dw0i3Dm4ryNCtAoId
	XQZva7MrUkceSpnYjGwlyNqimL/AY8lTAEDN2LuXxZ+qrgsktN1lFyhfBfa7l1U0foWsQUY/IPU
	ozkz+7UsAlTmJFO/aBK5K1zAGrw1Zvx9NxmGC+e1oTLY7q+aZEE3LKXTq2cjEHz0eXbNG32FP9e
	y+IFJ3LbBZNs3ewovAfMrnvmPKCPDOD/bEyf9cDyFKraBRvtJXLojYt9uqROpoxvLQ5vTCKSrl1
	tMCieeaUoflawdE7dGnzXxBtLOXMcnNPloD9qfMbzyYxML6nzX9N69UmeaASdlJao5L2YvtJH7v
	vWT/ETlDQ4r4R+FJo5NOZU/fxi6VCHoFi7hOeUCGBP3I/skEkbiM8XkqiYhui2aEilqJ2qAb7+C
	PBvGfQ5Z6c6KJu+WtP+T76GMjPfaiNAzBznrxPS4784
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2798388f8f.40.1797413814214;
        Wed, 16 Dec 2026 01:36:54 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm4289568f8f.13.2026.12.16.01.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:36:53 -0800 (PST)
Date: Wed, 16 Dec 2026 09:36:52 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayJXFtReS0gBtPGd@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local> <ayJKpBwWfTEwUjnf@chrisdown.name>
 <ayJXFtReS0gBtPGd@ashevche-desk.local>
Message-ID: <ayJbtNe3XTUDfMOz@chrisdown.name>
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

Hi Andy,

Andy Shevchenko writes:
>So, everything that depends on it from user space will be broken.

Hmm? The renaming in general comes from 0d97bae9abbe ("netconsole: register
one console per target") and not from this series. Or are you referring to
something else?

The commit message for that series already says that console=netcon0 no
longer refers to netconsole and shows the new /proc/consoles output.

Or did I miss your point?

Thanks!

Chris
