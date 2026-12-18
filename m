Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632630;
	b=XVY3ODQxiVDDSeIeCWIi5krzUKRQhHcfFbLT7h8dDgxte/uQF3Y+RoN9fMj72VdrMmYk
	 S6g+sE3zOQFVKXwrtUuwKlUV2R29jWFhmgRWzIb8ZXSwQY54HQqCVa5hbLcKObYawp0dm
	 UwgImb9e8vSYUOq+cz+MvPvwZVD6EPEW7tV81jFNFQp/p7rNdtv9/Z8Tdm7VEDpCfdjHc
	 PRaKF2kTdKIFSizXaxq3yoxmWxAZ5hw4/T+VKRQql7CMcqEfhm3rUdpEXnduxdOUrAeJ7
	 RcJ/AiHQ6cxn7bMY7yoXggZno+Mi3bpAxA+kKdEFh1ddSaWo2VM+c1gW4umgl4P9sZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
	b=BklUK/ffpg7WvLSqk36CTWaq4m3JWxbFdJw5VtOvvHmwklLBjtIBiSMFXjxU6XDh3dPn
	 36Z9AQ2thulGvShQK2suiAHU/8c1y4i81ypKQcX9Hlb1pjW+aPlgEz6P2tNm2DcIjca/U
	 A+LypkCpy6dNgnlHa3jOWgZLGwuvUhBCbcQvbOWqjrdaVZBaE4v01e/OZHFiRUTvzgijR
	 idLANLEHfC3oHKuLgN1kpuCv5/n1WMVYovYEPAXT13FZa9yz5Qq9cnWq5JCcBAjWN/Jnf
	 Zcp343F0W9HaYe8WAmXtxdZpa2kKQtdC854wi8jOy7PEAqQ2IwtepT+CCrkVE1FgqgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fo1zxgmd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652E2606A331
	for <printk@lists.linux.dev>; Fri, 18 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 652E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fo1zxgmd
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4c1ff2eabc0so115953b6e.1
        for <printk@lists.linux.dev>; Fri, 18 Dec 2026 14:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632628; cv=none;
        d=google.com; s=arc-20260327;
        b=lHE5qjIz7FfMplgCOexYuldgZ8f1YEcXONPttaNNb5HkaSmZzCcxTX5cdaYdSj9ZFP
         7jZX6mNad8RwR1p5S6bvKY4Mv1AutfAaeYqUmW0YwfpbaXStjmAIbqjKZwxvrVY9Dmow
         VZLHDZ/ThuqJPcBBOhUxh0r1Z3dvsqJ+556igr56oOtbw0Lbqk4VyIHqKbmFDWAdIP4e
         nMXoV4k4wYLYtEvyBYo01QD1uQ9BdamrQxeRFSTwx70Vg4wt5jPKs5VSy5oqlECtZlPy
         0qrKq1ltaCk7u4TrfgxNejhKbO2OJCYQ0TsoDjm2dmomZ1Gg8EjuEc/fSIgAbn3xLl0h
         kApw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        fh=1y3jwcmUvRd7945PtgpAQqkZI9TPbALbw7hTb0oYoXM=;
        b=OAc0MSF2OIChU1OC60VGHSXfsKcNDV+mdToGH73PtXSZpPMa6NDqIgnppHOJmFR7ww
         dbAEHZte5zt1cA+Rhe2cuGnL/bOu9wHb7jPMDONxW2uPiQ/jMr0cKPYJYaHN83b2o56u
         TpgVE8dDkVX+bc1KTpjAEY8ZxqRkHCB2OcQRMG4UVPcaCvXWFH+zk5ljd0Xl1VQn/Qun
         kkQggwM53hbiyHWRs/7xu7hxjm4pQTdnsN4YmL6SBKxPfucCWy7a7rk59rYJ+Q1xM5Wg
         kgqMrJPreWkkYtFMm5vxMOrGS9jYcwj3Dw3z0UBS1dcY629dvvMBG6znTUVaOQ7+nGmR
         +0WQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632628; x=1798237428; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=fo1zxgmdOaAAxDQaELYJgN20GCMBGzj+KxFPmebpgC3m73KsAZtPx4A7eXkKhy6T1A
         BR8BFzVJaprtqdszvEDVrCdScG7gDrTerEw5T0NUoAdNNI1DQzL94/7Vcu+ruNJwe3QE
         ZKaWa9ipIPCQuNpgJKiaxloC1Bh5sdcv0i3z+RZpoXhwHPoEpNvmyMxp/QPzU9KJLKRV
         Pzwppkvz7KrGorLfIB3OUKroq/UEbz4PddH7CrveH88ll10ZA2w3xkK1cpnBoXwoxYBl
         P3dq8ES2dndx6e95mLhiVz77z/il494p4PWasiHZfnRoh+4+2CsbYKOQFHwMnMqsJxtZ
         E5jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632628; x=1798237428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=okvje0r9W4lrE4O6CH90dQ3JIHV5nn14tZ2NuZ2Ddw2CR+LU5Zjf7++YX5YG/ZmpDv
         P69h3BBZ4lfLaSyJvBkLLvsX5Fvx9PC1jmvlETx6PJFGZiVay/4PDXIiF5P/Dih4t78r
         ji7VtMiutB7bxZbNPZOQ8sgegC7fJ0cY37eNynQ0tchyNOiNsfQe4e1Qw1OyTZb4sXP0
         h2tyo04Jd/KevHxB86IU+4I0DFWZ3jrUmk2o5+1nDBUQnh6TyARbaw7u6ZKXH6ZxS+RW
         SP0PH3jZIkxDPUzR/ObT4tSqJ7U+ibSBtMGbki651n5/wZcxNrXSVGTW1ZHQ4P/NIu7S
         EviQ==
X-Forwarded-Encrypted: i=1; AL+hErEFGZzOX1xiJO4x4Sw8dCKuUQ0N/RsJ2uS+Ygf29Qobx6PD+DB3nBELJvZOmUPqd90cwEtNSAc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGLW0zUV3W+D0CfkQkdUKkCq4QG6KNLTTNjfgR1URtqY5RZ/isZ
	l+NISe2ARLLFuGlSqfd8r5eBSK+mecXddEVm2iFccwgAZhQnvCPJjZMFkncbKHBRp/IOSevS2LU
	6y2FHwsnAQbHMysnZSgKQWerwbvsi8tzHZlcx4FeKSw==
X-Gm-Gg: AZFdTZfhEhfOiYcvM9JWNc5TzaP9wlfyb/qCv6YwyvWzSVjJXgPTy2KJSoVUtPprU+B
	FTlSMXOwQ6KZb01ine+/XuaZ0by+eG+ePZoyzarc1SE1ReDTIcr94/ARruEBavn0Mrr/xJffuH1
	G3QMAlleGnLk55gCdf5nFEYXFtQ7DBkSXt19vsXx2B+/7KOSha98NC8R3/nBBY2utsSsbAJkDzg
	yZ+jQAGu3pUSIdK7KZ/jlcaU1ByaNFbMekrBeqMKOeiP1TbX0KQnARIVl3YqUo89xOe/UUl0mSA
	/1OhK4LQlT7OljIUaivl2l/4EiQoJogBltntWFXuA5PNZIGAMPH23/B+WafKsBgkT9uLb9ajZW5
	Mzs3lJfer2X6kPxmbPjMaHwemAumw3/q3TTN2SAhlQ5U6j68GSFsl0XDjGwhJbzo8jJ2nO29qwA
	==
X-Received: by 2002:a05:6808:150f:b0:572:f9ab:c2c5 with SMTP id
 5614622812f47-585420ac9cemr160806b6e.4.1797632628266; Fri, 18 Dec 2026
 14:23:48 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:23:36 -0300
X-Gm-Features: Aa3M54romznDVAcA7ckhk6EzVvoM86uPJimPuYBOLCfn4CkNI9n1JCY1xiezc4k
Message-ID: <CAGSyskUPcTCFvw4KbCNC75pgopoR1X2FfmgjMvsON0Wzm=WXPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/4] netconsole: show the console of a target
 in configfs
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> The console of a target is called netcons_<index>. One needs to know the
> index to find the target in /proc/consoles, or to set the loglevel of
> its console once the per-console loglevel series [0] gives each console
> a directory in /sys/class/console.
>
> Let's a read-only console_name attribute to each target, which shows the
> name as /proc/consoles does:
>
>     # cat /sys/kernel/config/netconsole/target_beta/console_name
>     netcons_1
>
> The name is chosen when the target is created and stays the same for
> as long as the target exists, so it can be read before the target is
> enabled.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
