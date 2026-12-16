Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420955;
	b=hmsxsl2mRv5ZHM6E5NovCOPmkvxd2ow7t23XGueYuZXtRmyoH0p4O9plPXU4DZEQ2OKJ
	 qfQ0IKNDGTmIv8O4HeYEM4eHuPpxQgGHZGyCVQZydnT1g4utAX9de5atpuLnJAiRL1m2+
	 qP0/QQBXfwrs/YvTpJpRtbsLIoRgXKZFHrs13QytLvjOOcTze84gEv2QLLePdnb+wjUGm
	 ph3Tb7CWoYDyLaNU/xv+8qhigCaCi0ucwqVdle2BMf3eMM4ttaUtq0mOzc9ze5Uaikgqx
	 D1kxQIXeQI9LmQpmy5TIqtPjCTSOulqCFDVCjD/D0uhbRDfon5LioKlG9jNWHaTT1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420955;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8staAeVfLqYwcmNkH4Er0N3So2PeXDMT2m3A5V++RWA=;
	b=xLXcos+Is+2vIGyXEbl5Q4ztulcazHKs2y0PvS38gV3PrM+zvX0vjRu6zntF/lR6fXl2
	 Epa5N52IZjlQHsKKBH7CmqyctDV6pxM98E4hzjxDDh/UEW4NGaZvFTEvODnDu1WSYGeDH
	 KrbNsQxkB4u1z2Mh8XW4nP2Y3bPYYf1GujkeAit5sUoIookdf7e5BfVHeJr7Oko8wbsUX
	 Z2yDUSlybf/PgKhsa+BfRnW2GCFue7DuMTer4gmCHxTBxMfnH4uzoT+s35KHy1+UyxDc/
	 /IsgmlxYBx5miwGsz+ROxk30pN0xnC7PfWpDYzqGzeXn8rbnKKUp95XixQ91Aqmhpnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T+4WXj3e;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7D6606A320
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 11:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T+4WXj3e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797420956; x=1828956956;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8staAeVfLqYwcmNkH4Er0N3So2PeXDMT2m3A5V++RWA=;
  b=T+4WXj3eKTCmZ6nBBHd6HcX7kXsE0ZPH1jvuQGoMzIEtFQq1zwUEHU8k
   LLnr448epaeZy3n4RfFxfTZGn3FTV88ilM5wwW8TsXgouolKcX2ZBKUpn
   BnVrq/YGIVMY7Y0lCGpl3MAfGtdaMqD3mj4HNKAj/lq0WnGxIMoMJFfLk
   Y61cF2+QlerbOc6bvYwLcVtawQkTl4wiF7U7EjdkiE56vdBoQPj7OGoSN
   QeUL3kVZ+QeXS+Kl8hVFQ2sLFeN1yfbvQy8mM9C7a7hM9Zi3dPJJJYB27
   lNHgr/zstMaOtgt5yfe0VoF+gBcFLRWrilAISVTnZ2iqB2G9gWsOPXozH
   w==;
X-CSE-ConnectionGUID: pDPGj2bCSO2VpcJRYqOqlQ==
X-CSE-MsgGUID: IWqerR7ARFaA4eDgMuuRfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6526795"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6526795"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:35:55 -0800
X-CSE-ConnectionGUID: yuWwBR48SXeSQNdl7w40OQ==
X-CSE-MsgGUID: AFEz1r9pRF2iafi7mSUFjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17816702"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:35:49 -0800
Date: Wed, 16 Dec 2026 13:35:46 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
Message-ID: <ayJ3kk6knKngb8NR@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
 <ayJKpBwWfTEwUjnf@chrisdown.name>
 <ayJXFtReS0gBtPGd@ashevche-desk.local>
 <ayJbtNe3XTUDfMOz@chrisdown.name>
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
In-Reply-To: <ayJbtNe3XTUDfMOz@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 09:36:52AM +0000, Chris Down wrote:
> Andy Shevchenko writes:
> >So, everything that depends on it from user space will be broken.
> 
> Hmm? The renaming in general comes from 0d97bae9abbe ("netconsole: register
> one console per target") and not from this series. Or are you referring to
> something else?

So, this series renames it again, right?

> The commit message for that series already says that console=netcon0 no
> longer refers to netconsole and shows the new /proc/consoles output.

But does it clearly say that it's a deliberate ABI breakage with expectation
that nobody relies on it so far? Sorry, the thread is gone from my mailbox
I need to retrieve it to read again.

> Or did I miss your point?

-- 
With Best Regards,
Andy Shevchenko


