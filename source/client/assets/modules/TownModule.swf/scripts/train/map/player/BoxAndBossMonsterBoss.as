package train.map.player
{
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   
   public class BoxAndBossMonsterBoss extends OthRole
   {
      
      protected var talkBg:UISkin;
      
      protected var talkUic:Label;
      
      protected var timerId:uint = 0;
      
      protected const arr:Array = [];
      
      protected var myId:int;
      
      protected var showFlag:Boolean = true;
      
      protected var isShowTalk:Boolean = true;
      
      protected var eName:String;
      
      protected var txt:Label;
      
      protected var clickFlag:Boolean = true;
      
      public function BoxAndBossMonsterBoss(param1:int, param2:Boolean, param3:String)
      {
         super();
         this.myId = param1;
         this.talkBg = addChild(UIManager.getUISkin("black_bg2")) as UISkin;
         this.talkBg.setSize(120,60);
         this.talkBg.x = -50;
         this.talkBg.y = -150;
         this.talkBg.visible = false;
         this.doShowOne();
         this.eName = param3;
      }
      
      protected function get myTalks() : Array
      {
         return null;
      }
      
      public function doShowOne() : void
      {
         if(!this.isShowTalk)
         {
            return;
         }
         this.showOne(this.showFlag = !this.showFlag);
      }
      
      override protected function updateNameY(param1:int) : void
      {
         super.updateNameY(param1);
         this.reCoors(param1);
      }
      
      protected function get myImgId() : int
      {
         return 0;
      }
      
      protected function getTxtY(param1:int) : int
      {
         var _loc3_:Point = null;
         var _loc5_:XML = null;
         var _loc6_:Array = null;
         var _loc2_:int = param1 - 20;
         _loc5_ = XmlManager.abyss_enemyanchorPoint[_loc4_];
         var _loc4_:int = this.myImgId;
         _loc4_ > 0 && (_loc5_);
         if(_loc5_)
         {
            _loc6_ = _loc5_.@point.toString().split(",");
            _loc2_ = int(_loc6_[1]);
         }
         return _loc2_;
      }
      
      protected function reCoors(param1:int) : void
      {
         var _loc2_:int = this.getTxtY(param1);
         this.txt && removeChild(this.txt);
         this.txt = null;
         if(Boolean(this.eName) && this.eName != "")
         {
            this.txt = addChild(new Label(this.eName,TextFormatLib.format_0xFFB932_12px)) as Label;
            if(info.level != 0)
            {
               this.txt.htmlText = StringUtil.substitute("<font size=\'12\' color=\'#FFb932\'><font color=\'#ff0000\'>Lv.{0}</font> {1}</font>",info.level,this.eName);
            }
            this.txt.autoSize = TextFieldAutoSize.CENTER;
            this.txt.y = _loc2_;
            this.txt.x = -51;
            this.txt.width = 112;
         }
         this.talkBg && (this.talkBg.y = _loc2_ - this.talkBg.bitmapData.height);
      }
      
      public function showOne(param1:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         this.talkUic && this.talkUic.parent && this.talkUic.parent.removeChild(this.talkUic);
         this.talkBg.visible = false;
         if(!this.isShowTalk)
         {
            return;
         }
         if(!param1)
         {
            _loc5_ = 1000 + int(Math.random() * 1000000000) % 3000;
            this.clearTimer();
            this.timerId = setTimeout(this.doShowOne,_loc5_);
            return;
         }
         if(this.arr.length == 0)
         {
            for each(_loc6_ in this.myTalks)
            {
               this.arr.push(_loc6_);
            }
         }
         var _loc2_:int = int(this.arr.length);
         var _loc3_:int = Math.random() * 10000 % _loc2_;
         var _loc4_:String = this.arr[_loc3_];
         this.arr.splice(_loc3_,1);
         this.talkUic = addChild(new Label(_loc4_,TextFormatLib.format_0xFFB932_12px)) as Label;
         this.talkUic.width = 100;
         this.talkUic.wordWrap = true;
         this.talkUic.x = this.talkBg.x + 10;
         this.talkUic.y = this.talkBg.y + 6;
         this.talkBg.visible = true;
         this.clearTimer();
         this.timerId = setTimeout(this.doShowOne,5000);
      }
      
      private function clearTimer() : void
      {
         this.timerId && clearTimeout(this.timerId);
         this.timerId = 0;
      }
      
      override public function dispose() : void
      {
         this.clearTimer();
         super.dispose();
      }
      
      override public function mouseClickHandler() : void
      {
         this.clickFlag = false;
         setTimeout(this.resetClick,1000);
      }
      
      private function resetClick() : void
      {
         this.clickFlag = true;
      }
   }
}

