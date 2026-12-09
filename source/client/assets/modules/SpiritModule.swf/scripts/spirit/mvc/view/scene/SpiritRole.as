package spirit.mvc.view.scene
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.spirit.SpiritData;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.ParaEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.town.view.SpiritAvatar;
   import game.mvc.NoticeConst;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import util.ChineseString;
   import util.NumberUtilities;
   import util.time.TimeManager;
   
   public class SpiritRole extends UISprite
   {
      
      public static const curH:int = 600;
      
      public static const curW:int = 950;
      
      public static const curX:int = 130;
      
      public static const curY:int = 380;
      
      private var icon:SpiritAvatar;
      
      private var wordSp:Sprite;
      
      private var mc_equip:UISkin;
      
      private var mc_uping:MovieClip;
      
      private var spiritData:SpiritData;
      
      private var barSp:Sprite;
      
      private var txt_name:Label;
      
      public var headY:Number = 0;
      
      private var _speedX:int;
      
      private var _speedY:int;
      
      private var startTime:Number;
      
      private var moveTime:Number;
      
      private var moveOverFun:Function;
      
      private var sayOverTime:Number;
      
      private var stopSayTime:Number;
      
      private var preRandomSayTime:Number;
      
      private var mc_selected:MovieClip;
      
      public function SpiritRole(param1:SpiritData, param2:String)
      {
         super();
         this.preRandomSayTime = 0;
         this.spiritData = param1;
         this.icon = new SpiritAvatar();
         this.icon.mouseEnabled = true;
         this.icon.mouseChildren = false;
         this.icon.buttonMode = true;
         this.icon.addEventListener(NoticeConst.SPIRIT_ROLE_UPDATE_NAME_Y,this.updateYHandler);
         addChild(this.icon);
         this.name = this.spiritData.uid;
         this.updateSpiritBody(int(this.spiritData.action_tempID));
         this.updateSpiritState(this.spiritData.uid == param2);
         this.txt_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.updateSpiritLvAndName(this.spiritData);
         this.txt_name.y = this.headY - 25;
         addChild(this.txt_name);
         this.txt_name.x = this.icon.x - this.txt_name.textWidth / 2;
         if(this.spiritData.petUIoffset.length == 2)
         {
            if(int(this.spiritData.petUIoffset[0]) > 10000)
            {
               this.txt_name.x += int(this.spiritData.petUIoffset[0]) - 10000;
            }
            else
            {
               this.txt_name.x -= int(this.spiritData.petUIoffset[0]);
            }
         }
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      private function updateYHandler(param1:ParaEvent) : void
      {
         this.headY = param1.para.fy;
         this.mc_uping && (this.mc_uping.y = this.headY + 10);
         this.txt_name && (this.txt_name.y = this.headY - 25);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(Boolean(this.mc_selected) && Boolean(this.mc_selected.parent))
         {
            return;
         }
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(_loc2_)
         {
            _loc4_ = int(this.spiritData.expUpgradeID);
            _loc3_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc4_,this.spiritData.level + 1));
         }
         this.createExpBar(this.spiritData.exp,_loc3_,this.spiritData.grow_up_exp,this.spiritData.getPetNextGrowNeedValue());
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.barSp && this.barSp.parent && removeChild(this.barSp);
      }
      
      public function updateSpiritLvAndName(param1:SpiritData) : void
      {
         this.txt_name.htmlText = "Lv." + param1.level + "  <font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + param1.name + "</font>";
      }
      
      public function updateSpiritBody(param1:int) : void
      {
         this.icon.body && this.icon.body.dispose();
         this.icon.body = null;
         this.icon.init(int(this.spiritData.action_tempID));
      }
      
      public function updateSpiritAction(param1:int) : void
      {
         removeEventListener(Event.ENTER_FRAME,this.frameChangeHandler);
         this.icon.body.setAction(param1);
      }
      
      public function updateSpiritState(param1:Boolean, param2:Boolean = false) : void
      {
         if(param1)
         {
            this.mc_equip = this.mc_equip || UIManager.getUISkin("spirit_equiping");
            this.mc_equip.x = this.icon.scaleX < 0 ? this.icon.x - 42 : this.icon.x - 25;
            this.mc_equip.y = this.icon.y - 60;
            this.mc_equip.parent || addChild(this.mc_equip);
            if(this.spiritData.petUIoffset.length == 2)
            {
               if(int(this.spiritData.petUIoffset[0]) > 10000)
               {
                  this.mc_equip.x = this.icon.scaleX < 0 ? (this.mc_equip.x = this.mc_equip.x + (int(this.spiritData.petUIoffset[0]) - 10000)) : (this.mc_equip.x = this.mc_equip.x - (int(this.spiritData.petUIoffset[0]) - 10000));
               }
               else
               {
                  this.mc_equip.x = this.icon.scaleX < 0 ? (this.mc_equip.x = this.mc_equip.x + int(this.spiritData.petUIoffset[0])) : (this.mc_equip.x = this.mc_equip.x - int(this.spiritData.petUIoffset[0]));
               }
            }
         }
         else
         {
            this.mc_equip && this.mc_equip.dispose();
            this.mc_equip && this.mc_equip.parent && removeChild(this.mc_equip);
            this.mc_equip = null;
         }
         if(param2)
         {
            this.mc_uping = this.mc_uping || AssetManager.getMc("pet.Notice_CanUpMC");
            if(this.icon.scaleX < 0)
            {
               this.mc_uping.x = -this.icon.width;
            }
            else
            {
               this.mc_uping.x = 0;
            }
            this.mc_uping.y = this.headY + 10;
            this.mc_uping.parent || addChild(this.mc_uping);
            if(this.spiritData.petUIoffset.length == 2)
            {
               if(int(this.spiritData.petUIoffset[0]) > 10000)
               {
                  this.mc_uping.x = this.icon.scaleX < 0 ? (this.mc_uping.x = this.mc_uping.x + (int(this.spiritData.petUIoffset[0]) - 10000)) : (this.mc_uping.x = this.mc_uping.x - (int(this.spiritData.petUIoffset[0]) - 10000));
               }
               else
               {
                  this.mc_uping.x = this.icon.scaleX < 0 ? (this.mc_uping.x = this.mc_uping.x + int(this.spiritData.petUIoffset[0])) : (this.mc_uping.x = this.mc_uping.x - int(this.spiritData.petUIoffset[0]));
               }
            }
         }
         else
         {
            this.mc_uping && this.mc_uping.stop();
            this.mc_uping && this.mc_uping.parent && removeChild(this.mc_uping);
            this.mc_uping = null;
         }
      }
      
      public function isSaying() : Boolean
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         return this.wordSp != null || _loc1_ - this.sayOverTime <= this.stopSayTime;
      }
      
      public function sayWord() : void
      {
         var _loc1_:XMLList = XmlManager.getXml("genius_chatTips").children();
         var _loc2_:int = Math.floor(_loc1_.length() * Math.random());
         var _loc3_:String = _loc1_[_loc2_].@text;
         this.wordSp = this.createWordSp(_loc3_);
         var _loc4_:Timer = new Timer(5000,1);
         _loc4_.addEventListener(TimerEvent.TIMER_COMPLETE,this.sayOverHandler);
         _loc4_.start();
      }
      
      public function get moveSpeed() : int
      {
         return this.icon.body.moveSpeed / 2;
      }
      
      public function get speedX() : int
      {
         if(this.x >= curW || this.x < curX)
         {
            this.x = this.x >= curW ? curW : curX;
            this._speedX = -this._speedX;
         }
         this.scaleX = this._speedX / Math.abs(this._speedX);
         this.mc_equip && (this.mc_equip.x = this.icon.scaleX < 0 ? this.icon.x - 42 : this.icon.x - 25);
         if(this.mc_equip)
         {
            if(this.spiritData.petUIoffset.length == 2)
            {
               if(int(this.spiritData.petUIoffset[0]) > 10000)
               {
                  this.mc_equip.x = this.icon.scaleX < 0 ? (this.mc_equip.x = this.mc_equip.x + (int(this.spiritData.petUIoffset[0]) - 10000)) : (this.mc_equip.x = this.mc_equip.x - (int(this.spiritData.petUIoffset[0]) - 10000));
               }
               else
               {
                  this.mc_equip.x = this.icon.scaleX < 0 ? (this.mc_equip.x = this.mc_equip.x + int(this.spiritData.petUIoffset[0])) : (this.mc_equip.x = this.mc_equip.x - int(this.spiritData.petUIoffset[0]));
               }
            }
         }
         return this._speedX;
      }
      
      public function get speedY() : int
      {
         if(this.y >= curH || this.y <= curY)
         {
            this.y = this.y >= curH ? curH : curY;
            this._speedY = -this._speedY;
         }
         return this._speedY;
      }
      
      public function moveStep(param1:int, param2:int, param3:Function) : void
      {
         var _loc4_:Number = this.moveSpeed / 30;
         this.updateSpiritAction(1);
         if(Math.cos(param2) < 0)
         {
            this._speedX = -_loc4_;
         }
         if(Math.cos(param2) > 0)
         {
            this._speedX = _loc4_;
         }
         if(Math.cos(param2) == 0)
         {
            this._speedX = 0;
         }
         if(Math.sin(param2) < 0)
         {
            this._speedY = -_loc4_;
         }
         if(Math.sin(param2) > 0)
         {
            this._speedY = _loc4_;
         }
         if(Math.sin(param2) == 0)
         {
            this._speedY = 0;
         }
         this.scaleX = this._speedX / Math.abs(this._speedX);
         this.preRandomSayTime = this.startTime = TimeManager.getInstance().getTime();
         this.moveTime = param1 * 1000;
         this.moveOverFun = param3;
         addEventListener(Event.ENTER_FRAME,this.frameChangeHandler);
      }
      
      private function frameChangeHandler(param1:Event) : void
      {
         var _loc5_:Number = NaN;
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if(!this.isSaying())
         {
            if(_loc2_ - this.preRandomSayTime > 1000)
            {
               _loc5_ = Number(NumberUtilities.random(0,8));
               this.preRandomSayTime = _loc2_;
               if(_loc5_ < 1)
               {
                  this.sayWord();
               }
            }
         }
         if(_loc2_ - this.startTime >= this.moveTime)
         {
            removeEventListener(Event.ENTER_FRAME,this.frameChangeHandler);
            this.moveOverFun && this.moveOverFun(this);
            return;
         }
         var _loc3_:int = this.speedX;
         var _loc4_:int = this.speedY;
         this.x += _loc3_;
         this.y += _loc4_;
      }
      
      private function sayOverHandler(param1:TimerEvent) : void
      {
         param1.stopImmediatePropagation();
         param1.currentTarget.removeEventListener(TimerEvent.TIMER_COMPLETE,this.sayOverHandler);
         clearAllChild(this.wordSp);
         this.wordSp.parent && this.wordSp.parent.removeChild(this.wordSp);
         this.wordSp = null;
         this.sayOverTime = TimeManager.getInstance().getTime();
         this.stopSayTime = (Math.floor(Math.random() * 120) + 30) * 1000;
      }
      
      private function createWordSp(param1:String) : Sprite
      {
         var _loc2_:Sprite = new Sprite();
         var _loc3_:UISkin = UIManager.getUISkin("spiritSayWord_bg");
         _loc2_.addChild(_loc3_);
         var _loc4_:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
         if(param1.length < 9)
         {
            _loc4_.autoSize = "center";
            _loc4_.x = 2;
            _loc4_.y = 4;
         }
         else
         {
            _loc4_.multiline = true;
            _loc4_.wordWrap = true;
            _loc4_.x = 6;
            _loc4_.y = 1;
         }
         _loc4_.width = 120;
         _loc4_.text = param1;
         _loc2_.addChild(_loc4_);
         _loc3_.height = _loc4_.height + 15;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = this.headY - _loc2_.height - 10;
         addChildAt(_loc2_,0);
         return _loc2_;
      }
      
      private function createExpBar(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.barSp = new Sprite();
         this.barSp.y = this.headY - 40;
         this.barSp.x = this.icon.x - this.icon.width / 2;
         if(this.icon.scaleX < 0)
         {
            this.barSp.x = this.icon.x + this.icon.width / 2 - 120;
         }
         else
         {
            this.barSp.x = this.icon.x - this.icon.width / 2;
         }
         addChild(this.barSp);
         var _loc5_:ProgressBar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"),110);
         _loc5_.x = 10;
         _loc5_.y = 11;
         this.barSp.addChild(_loc5_);
         _loc5_.updateProgressByVal(param1,param2);
         var _loc6_:ProgressBar = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),110);
         _loc6_.x = 10;
         _loc6_.y = 25;
         this.barSp.addChild(_loc6_);
         _loc6_.updateProgressByVal(param3,param4);
         var _loc7_:UISkin = UIManager.getUISkin("spirit_exp_barbg");
         this.barSp.addChild(_loc7_);
         var _loc8_:Label = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         _loc8_.autoSize = "center";
         _loc8_.x = 10;
         _loc8_.y = 6;
         _loc8_.width = 110;
         _loc8_.text = "EXP " + this.localValue(param1) + "/" + this.localValue(param2);
         this.barSp.addChild(_loc8_);
         var _loc9_:Label = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         _loc9_.autoSize = "center";
         _loc9_.x = 10;
         _loc9_.y = 20;
         _loc9_.width = 110;
         _loc9_.text = "GR " + this.localValue(param3) + "/" + this.localValue(param4);
         this.barSp.addChild(_loc9_);
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(param1)
         {
            this.mc_selected = this.mc_selected || AssetManager.getMc("copy.YellowArrowEffects");
            this.mc_selected.y = this.headY - 25;
            if(this.icon.scaleX < 0)
            {
               this.mc_selected.x = this.icon.x - 16;
               if(this.spiritData.petUIoffset.length == 2)
               {
                  if(int(this.spiritData.petUIoffset[0]) > 10000)
                  {
                     this.mc_selected.x -= int(this.spiritData.petUIoffset[0]) - 10000;
                  }
                  else
                  {
                     this.mc_selected.x += int(this.spiritData.petUIoffset[0]);
                  }
               }
            }
            else
            {
               this.mc_selected.x = this.icon.x + 13;
               if(this.spiritData.petUIoffset.length == 2)
               {
                  if(int(this.spiritData.petUIoffset[0]) > 10000)
                  {
                     this.mc_selected.x += int(this.spiritData.petUIoffset[0]) - 10000;
                  }
                  else
                  {
                     this.mc_selected.x -= int(this.spiritData.petUIoffset[0]);
                  }
               }
            }
            this.mc_selected.parent || addChild(this.mc_selected);
         }
         else
         {
            this.mc_selected.stop();
            this.mc_selected.parent && removeChild(this.mc_selected);
            this.mc_selected = null;
         }
      }
      
      override public function set scaleX(param1:Number) : void
      {
         this.icon.scaleX = param1;
         if(param1 < 0)
         {
            this.txt_name.x = this.icon.x - this.txt_name.textWidth;
            if(this.spiritData.petUIoffset.length == 2)
            {
               if(int(this.spiritData.petUIoffset[0]) > 10000)
               {
                  this.txt_name.x -= int(this.spiritData.petUIoffset[0]) - 10000;
               }
               else
               {
                  this.txt_name.x += int(this.spiritData.petUIoffset[0]);
               }
            }
         }
         else
         {
            this.txt_name.x = this.icon.x - this.txt_name.textWidth / 2;
            if(this.spiritData.petUIoffset.length == 2)
            {
               if(int(this.spiritData.petUIoffset[0]) > 10000)
               {
                  this.txt_name.x += int(this.spiritData.petUIoffset[0]) - 10000;
               }
               else
               {
                  this.txt_name.x -= int(this.spiritData.petUIoffset[0]);
               }
            }
         }
      }
      
      public function updateSpiritData(param1:SpiritData, param2:String) : void
      {
         this.updateSpiritBody(int(param1.action_tempID));
         this.updateSpiritState(param1.uid == param2);
         this.updateSpiritLvAndName(param1);
      }
      
      override public function dispose() : void
      {
         this.icon.dispose();
         this.icon = null;
         TweenLite.killTweensOf(this);
         super.dispose();
         this.moveOverFun = null;
         this.mc_uping && this.mc_uping.stop();
         this.mc_uping = null;
      }
   }
}

