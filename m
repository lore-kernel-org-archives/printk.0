Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014059;
	b=hzjNAJqAf5zaEcGvxYztT0/abnTEZD8vLH97TRP4Ozwa+HrIG4ln4hyHijENI+QQdChw
	 zyZ+4sBs6eJNvnZmyK0oB9Z9/t0uNmawNwx9UgAfTEI9rDjwFQhM1kqcHWwNjARd3f5Cs
	 icZ2F1D2T6MBC8uWBPTAs98arhg2vXhDd+T4eUFUoAIDnQIAYSTMLB0S9Xe6ozM8VBX3N
	 QNgfPalheJabdsBjTnk4HB/MDbCJAVZDIbrndknNLclBt4eLKKr258YKtluUV03zGYsOs
	 AfuJi4Lq8IRQUrAA4trgcuxsz5nIgbV1d8159x4uM3M8EQBhi6cHl2bqjLzbG2PTu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
	b=Hi9eThGF+1Us2jQEr0Fu5Cr7sdITfM/4O12Y/BMVfMfZriqrn8/J87FUQ/OteYkD8Sfa
	 PoJSa9WU3I+hYr1Bmkm6MwDcuaJcQPv/taHVSfu+/9YbZt5hDftDhdqjcdzxnqsRsgML/
	 gWQVSmRfcMyHbRaC94JWbh3ZJyR5LnzRHwtMRXUEEUQLD/lSuEsGiiPxuhq24Kr0l4Idw
	 JdTsXqvNCf6hPLQcB29qoRoSp+HGU9Kwa7gI4CXLw8ojaxMbLSrAlisxWoXaRw2uAVKd8
	 gA2nQuN7lnepyA6LKr0SZLarT3QmHpxAbAYj6/qOvEZ2kOKWDtEUxVQUTwcpTKjaBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z2PQdxhC;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF1D606A33B
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 18:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF1D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z2PQdxhC
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b335eeb340so12576977b3.0
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 10:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014058; x=1797618858; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=Z2PQdxhCg/9EsI2o4r/H8q5uiqwSxuxXri4qLXqbeUGLLHzvCw/4QUTwBHGjgsmWYc
         2PHWC5i0veDki0TSx8OGwlzGOlypD2fYUA1Ku/SSksGdTrpN6UXp9/y+VeR0e/nR4mq+
         ZznqyKBPY73mAV2diUw1HBgQdK5eBl+m5oGdg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014058; x=1797618858;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=oWn9qKhb/yHJh19m4fV9wkhu2xitr7FSzLE5FZTf9hTAeiRDnC0u4IiKSlVcACAXX7
         Cwfpw0B3aDgTWX3UzIrI0tOL/J54htD1XONFxN9++l6Sxhv7nGNW+WLo6iGCc+K0qF0O
         wWVWSK53o6YaGzScqdei/HaGSJdIqUeNj6BGocXVof/Mg89n4YHnn9IH6lRuJRNA/eTF
         QCgoKJCXPpjz77+kiQV7HroitoO+LMWz0EKtFgitCjoJkYduJcz8ir+JRrKvjhB2b8pz
         HUlOw5fed2fhtjwLbX0J8DefN9d5Ziomu8PgDjOobvUSKnY+dM6cLswfMKKwaacm4sEH
         EKAA==
X-Forwarded-Encrypted: i=1; AL+hErFFTsdyALK1uheGzsp57TMfmyq7jyY2KLHvRjrmDOvcuOoPh6BTi07AHJUpxJ9tGE4ZqG3LcsQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGRQrWBRY31yt475r49KBFvFalLy2KP3B1KFgJerQz2vbvoUMhU
	CI+U/mvxsnKDeUzTftZgLSq1fWkh864AulqY4PK2wZmXVLzwZ3zx2XXncBPP4UH5iFc=
X-Gm-Gg: AZFdTZeElmsvZZlelbrkjDu3T2G3GlE1PUAKBoQM4y+wzDna4iZIBI9oOHQoZjijhTG
	HvzOS+0dejkQIqSQd68KT3ZBNMFRMYPkifsm8CanoF25gqpXWUoCdxCWnj6imPg8kRkTjJTkZ0J
	Qg1l+MpcLLUBxQzGhXxaxy4IbrADdfjSIkCcCZqeEosjP78N6kH4jTESl8JmyjDAratbrUTZQUH
	esxEWJG9KrRwq12/n0ch/IEBzIBnfEAC/Aajv0g+VWdMq/5fq5W/dL7O9EasRIeL6nSGZWdScPl
	uu2ESBouzb6JY33+j1owjqQ1+JbDRK2CfHudB5n11WSLbq4kZAjzTphkDzWXgAM9FWxvZZ3gsy5
	poX6zJar/QUWcW++oYWpYeq7+PRg3TCMfX0bI5gbOX6iRye3ji/VekxvSpAetmrj0G/afvAUrC2
	Pw6lh9R6oe4mDsZAs/4vujffah87AJkSeNYyN1074SIF+4bOYubVM7wcOCIfKZ2N7Cwb8iNLaco
	v1EtkICrkWrUiqUvqSKEMRTbDrPrd01au9vTw05d5B1efcJNleVoqtqy/VBomUY6XjUJwlW9y1V
	HuN/7wB5qBeJn0qJj0zxFu9xHfvESFQ1RiDlSXoBMe9INmTj1ALQ491ftEG3X+lQT33eGwhmeU2
	tvbOVp+1+xt7T2DURqgM56aZmodZEn0NkvE6lymgnODEQGzZh0zaBtJDRYoAQLjUa4YxcB8HR2V
	6RnDgiIiV2w8lzDOvMKC7GCsBzx/uNR6ZDnLkxF3Za9c9j3oY9WRJtMqcItqBFkciZWctDHdev0
	F+wdzXBsC+eYg/XGd/qH5K1w72lhATYpccl+Qp7
X-Received: by 2002:a05:690c:85:b0:8b1:3707:86a7 with SMTP id 00721157ae682-8b75eb0b915mr21353187b3.83.1797014058138;
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm13803287b3.44.2026.12.11.10.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:17 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:16 -0500
Message-ID: <503f061c416eb822b051dc2e8607954970c8c6e7.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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

Since commit c83a20662dd0 ("proc: Add nbcon support for
/proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
console, but the table in proc.rst was never updated. Let's do so.

The example output also never showed the spaces for unset flags, so
replace it with what a current kernel booted with "console=tty0
console=ttyS0" shows.

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..1afa607a2152 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC Np a)    4:64
+  tty0                 -WU (E   p  )    4:1
 
 The columns are:
 
@@ -1685,6 +1685,7 @@ The columns are:
 | flags              | * E = it is enabled                                   |
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
+|                    | * N = it is an nbcon console                          |
 |                    | * p = it is used for printk buffer                    |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
-- 
2.56.1

