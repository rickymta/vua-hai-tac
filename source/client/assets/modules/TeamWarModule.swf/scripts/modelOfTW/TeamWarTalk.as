package modelOfTW
{
   import game.manager.XmlManager;
   
   public class TeamWarTalk
   {
      
      private var _data:XML = <root>
 <showWords des="上场">
<word>哥上场啦</word>
<word>终于等到我上场了</word>
</showWords>

<winOneTimes des="胜利1场">
<word>你吖不堪一击！</word>
<word>瓦咔咔轻松胜利！</word>
</winOneTimes>

<winTwoTimes des="胜利2场">
<word>哥已连胜2场</word>
<word>瓦咔咔轻松胜利2场</word>
</winTwoTimes>

<winThreeTimes des="胜利3场">
<word>哥已连胜3场</word>
<word>瓦咔咔轻松胜利3场</word>
</winThreeTimes>

<winFourTimes des="胜利4场">
<word>哥已连胜4场</word>
<word>瓦咔咔轻松胜利4场</word>
</winFourTimes>

<winFiveTimes des="胜利5场">
<word>哥已连胜5场</word>
<word>瓦咔咔轻松胜利5场</word>
</winFiveTimes>

<winSixTimes des="胜利6场">
<word>哥已连胜6场</word>
<word>瓦咔咔轻松胜利6场</word>
</winSixTimes>
			
			
<win3End des="连胜3下场">
<word>哥已连胜下场，大家欢呼吧！</word>
<word>大家欢呼吧！</word>
</win3End>

<win4End des="连胜4下场">
<word>哥已连胜下场，大家欢呼吧！</word>
<word>大家欢呼吧！</word>
</win4End>

<win5End des="连胜5下场">
<word>哥已连胜下场，大家欢呼吧！</word>
<word>大家欢呼吧！</word>
</win5End>
			
<win6End des="连胜6下场">
<word>哥已连胜下场，大家欢呼吧！</word>
<word>大家欢呼吧！</word>
</win6End>
</root>;
      
      private var shangChang:Array;
      
      private var lianSheng:Array;
      
      private var xiaChang:Array;
      
      public function TeamWarTalk()
      {
         super();
         if(XmlManager.battletalk != null)
         {
            this._data = XmlManager.battletalk;
         }
         this.shangChang = [];
         this.lianSheng = [];
         this.xiaChang = [];
         var _loc1_:XMLList = this._data.showWords;
         var _loc2_:int = _loc1_.children().length();
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.shangChang.push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.winOneTimes;
         _loc2_ = _loc1_.children().length();
         this.lianSheng.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.lianSheng[0].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.winTwoTimes;
         _loc2_ = _loc1_.children().length();
         this.lianSheng.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.lianSheng[1].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.winThreeTimes;
         _loc2_ = _loc1_.children().length();
         this.lianSheng.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.lianSheng[2].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.winFourTimes;
         _loc2_ = _loc1_.children().length();
         this.lianSheng.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.lianSheng[3].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.winFiveTimes;
         _loc2_ = _loc1_.children().length();
         this.lianSheng.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.lianSheng[4].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.winSixTimes;
         _loc2_ = _loc1_.children().length();
         this.lianSheng.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.lianSheng[5].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.win3End;
         _loc2_ = _loc1_.children().length();
         this.xiaChang.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.xiaChang[0].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.win4End;
         _loc2_ = _loc1_.children().length();
         this.xiaChang.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.xiaChang[1].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.win5End;
         _loc2_ = _loc1_.children().length();
         this.xiaChang.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.xiaChang[2].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
         _loc1_ = this._data.win6End;
         _loc2_ = _loc1_.children().length();
         this.xiaChang.push([]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this.xiaChang[3].push(String(_loc1_.children()[_loc3_]));
            _loc3_++;
         }
      }
      
      private function shuffle(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:uint = param1.length;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = Math.floor(Math.random() * _loc4_);
            _loc3_ = param1[_loc5_];
            param1[_loc5_] = param1[_loc2_];
            param1[_loc2_] = _loc3_;
            _loc5_++;
         }
      }
      
      public function prase(param1:XML) : void
      {
         this._data = param1;
      }
      
      public function getRandomShangChang() : String
      {
         var _loc1_:uint = this.shangChang.length;
         _loc1_ = Math.floor(Math.random() * _loc1_);
         return this.shangChang[_loc1_];
      }
      
      public function getRandomLianSheng(param1:int) : String
      {
         var _loc2_:Array = null;
         var _loc3_:uint = 0;
         if(param1 <= this.lianSheng.length && param1 > 0)
         {
            _loc2_ = this.lianSheng[param1 - 1];
            _loc3_ = _loc2_.length;
            _loc3_ = Math.floor(Math.random() * _loc3_);
            return _loc2_[_loc3_];
         }
         throw new Error("连胜次数不对,连胜次数和配置不一致....找小俞::bug id : 2012-3-28 14:53:11");
      }
      
      public function getRandomXiaChang(param1:int) : String
      {
         var _loc2_:Array = null;
         var _loc3_:uint = 0;
         if(param1 - 3 <= this.xiaChang.length && param1 - 3 >= 0)
         {
            _loc2_ = this.xiaChang[param1 - 3];
            _loc3_ = _loc2_.length;
            _loc3_ = Math.floor(Math.random() * _loc3_);
            return _loc2_[_loc3_];
         }
         throw new Error("连胜次数大于下场最大次数,连胜次数和配置不一致....找小俞::bug id : 2012-3-28 14:53:11");
      }
   }
}

