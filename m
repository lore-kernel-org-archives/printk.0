Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897614;
	b=dN+xh09nDUCp1ED3sIDz+NArV1WXgubB3QMesCI/7knqIPT4dE2+Hokc2HJhqeO+11bi
	 TnJ32Un5Ydzfbxo+6EGtLjWILGynI2QHnMv0l1cBdRYHOhzHSvZublP5EWnRWQFC5fhqh
	 BLuLCTllLOBoAR28a0dqizm+FAklVJpfjtQdYHsZYdS0FIha3DaZAVhCGMRoUr1SalVMu
	 o8d1NSuurIp90DFG3A0y+2mVGT+rdEnETvX9TV+XN+d8QMfxxOMLFNiNEPAAVCX5uhzmb
	 lU8WWXr4vdzaomV8qnALArzhf7RV7DFAqITKRwqGgKhwhfrKvJ/prZRe7oyxK93x4/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897614;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Igtyv3aj3YGw3SLliveXNEasElUKCVX1dJB3YwlNriI=;
	b=OscugBq3v1rFKNsZ5ufxdv7I3j4/bd306/CgvwuqQrr9jL5mA/I526n/NlcI2s6xyXNZ
	 Vzi5tXZFsFiYaCWU6otSEQYAVXqscN+jWMruN/7xn2OF1PB+u/N0SvxiNes642rP2dMac
	 ZNu8AiL/E9Tyaxc9WVuV+GpjnQaxCo2YESosC3VMz9yLLBteXYUC6iZpuDHjvQLlNosbO
	 WT8SaC3jWL3uiIanrFH8tHnOgaxEziUctNfowuFltyWZ/ujKuxwPLrBK4ph7cKcqReXn9
	 8Sks/AAB7fJA7Nd5bV/iBk/qT4GmjMBH2KqG+mk/T+k7YtJE9v+8b7qxhXF0ryFm9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mbA0lIn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Xyvh1XuA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D07606A696
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 10:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D07606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mbA0lIn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Xyvh1XuA
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796897612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Igtyv3aj3YGw3SLliveXNEasElUKCVX1dJB3YwlNriI=;
	b=1mbA0lInWehyX1Mr7HScSsS9fXilUSKGsmikYoD5auExnbw26qXUg9OHvgIICv9pWfIdLb
	st36onlNdXnRPa9R98mLiUhqq7dN1MQSRT1mJS7lzKLQrlblj6Pajro1xx/AdtKaj5fWoL
	MhCG4FPPWqJIg+6huVWdKqu/MRjSVvIW/b/7ai064JtrAOmXGovqc4O9kb9wFvu4h2P2fm
	1i+QyOM2SRzz3eyCGrFPCu4FzOe8somBCF3RtRdVocNXKNcRVxsLATmI7Wco0PorSL9d+A
	z8Gz8GILU0sIySCzvBT53NQtNgkjz4HDbc6lCkzFOrPHgZuuqS+z+o2PAFbaIw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796897612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Igtyv3aj3YGw3SLliveXNEasElUKCVX1dJB3YwlNriI=;
	b=Xyvh1XuA3WdQHjUYNdCNmQgBCJuKq5xeO/7KRKL3kZPmDzIlHX3oTkZm3XjnIP/jT8e5CO
	DQsoLfwfnJ0ujtDQ==
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Petr Mladek
 <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
Date: Thu, 10 Dec 2026 11:19:31 +0106
Message-ID: <871p7pzbn8.fsf@jogness.linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/filesystems/proc.rst | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index fa7a468e8edf..7286f02369e4 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
>  /dev/console, you may simply look into the file /proc/consoles::
>  
>    > cat /proc/consoles
> -  tty0                 -WU (ECp)       4:7
> -  ttyS0                -W- (Ep)        4:64
> +  ttyS0                -W- (EC N  a)    4:64

What example are you using where CON_PRINTBUFFER (p) is no longer set?

> +  tty0                 -WU (E   p  )    4:1
>  
>  The columns are:
>  
> @@ -1685,6 +1685,7 @@ The columns are:
>  | flags              | * E = it is enabled                                   |
>  |                    | * C = it is preferred console                         |
>  |                    | * B = it is primary boot console                      |
> +|                    | * N = it is an nbcon console                          |
>  |                    | * p = it is used for printk buffer                    |

And this description of p is pretty bad. It should be something like:

   |                    | * p = it is replays printk backlog on registration

But I suppose that should be in another patch?

John Ogness
