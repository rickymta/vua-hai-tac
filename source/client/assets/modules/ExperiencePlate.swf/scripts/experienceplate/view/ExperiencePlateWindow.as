package experienceplate.view
{
   import experienceplate.mediator.ExperiencePlateMediator;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   
   public class ExperiencePlateWindow extends PopUpWindow
   {
      
      public const radius:int = 110;
      
      public var optionCount:int = 8;
      
      public var turner:Sprite;
      
      public var turnImg:UISkin;
      
      public var btnGo:Button;
      
      public var btnImmediate:Button;
      
      public const perTurnRadiusMax:Number = 27.5;
      
      public var perTurnRadius:Number = 27.5;
      
      public var endRadiusValue:int;
      
      public var currentRadiusValue:Number = 0;
      
      public const roundOffsetArr:Array = [{
         "x":-5,
         "y":-12
      },{
         "x":0,
         "y":-7
      },{
         "x":0,
         "y":-2
      },{
         "x":-5,
         "y":-7
      },{
         "x":-5,
         "y":-5
      },{
         "x":-10,
         "y":-6
      },{
         "x":0,
         "y":-20
      },{
         "x":0,
         "y":-10
      }];
      
      public var originalBtn:Button;
      
      public var rightArea:Sprite;
      
      public var doubleBtn:Button;
      
      public var tripleBtn:Button;
      
      public var fourfoldBtn:Button;
      
      public var batchBtn:ImgButton;
      
      public var goldTimes:Label;
      
      public var freeTimes:Label;
      
      public var expMinute:Label;
      
      private const minSpeed:int = 3;
      
      private var beginEnd:Boolean = false;
      
      private var _grainMove:GrainMove;
      
      private var roundObjs:Array;
      
      public var helpBtn:Button;
      
      public function ExperiencePlateWindow()
      {
         var _loc1_:Sprite = null;
         var _loc2_:DisplayObject = null;
         var _loc11_:Label = null;
         var _loc12_:Object = null;
         super(670,562);
         this.isLive = false;
         this.setTitleImageData(AssetManager.getImgData("ExperiencePlateMainTitle"));
         addChild(_loc2_ = UIManager.getUISkin("ExperiencePlateBg"));
         _loc2_.x = -88;
         _loc2_.y = -21;
         addChild(this.expMinute = new Label(Globalization.getString("experienceplate.34"),TextFormatLib.format_verdana_0x00FF00_14px));
         this.expMinute.x = 430;
         this.expMinute.y = 94;
         addChild(this.turner = new Sprite());
         this.turner.x = 371;
         this.turner.y = 290;
         this.turner.addChild(_loc1_ = new Sprite());
         _loc1_.graphics.beginFill(16711680);
         _loc1_.graphics.drawCircle(2,2,2);
         _loc1_.graphics.endFill();
         _loc1_.x = -(_loc1_.width >> 1);
         _loc1_.y = -(_loc1_.height >> 1);
         this.turner.addChild(this.turnImg = UIManager.getUISkin("ExperiencePlatePoint"));
         this.turnImg.x = -(this.turnImg.width >> 1);
         this.turnImg.y = -(this.turnImg.height >> 1);
         var _loc3_:Array = XmlManager.roulette.elements()[0].@addTime.toString().split("|");
         this.optionCount = _loc3_.length;
         this.roundObjs = [];
         var _loc4_:int = MainData.getInstance().groupData.roleModle.level + int(XmlManager.roulette.elements()[0].@expAdd);
         var _loc5_:int = int(_loc4_ * int(XmlManager.roulette.elements()[0].@expBase));
         var _loc6_:int = 0;
         while(_loc6_ < this.optionCount)
         {
            _loc11_ = new Label(String(_loc5_ * int(_loc3_[_loc6_])),TextFormatLib.format_0xFFF000_12px);
            addChild(_loc1_ = new Sprite());
            _loc1_.addChild(_loc11_);
            this.roundObjs.push(_loc1_);
            _loc12_ = this.roundOffsetArr[(_loc6_ + 6) % this.optionCount];
            _loc11_.x = _loc12_.x;
            _loc11_.y = _loc12_.y;
            _loc1_.x = this.radius * Math.cos(2 * ((_loc6_ + 6) % this.optionCount) / this.optionCount * Math.PI) + this.turner.x;
            _loc1_.y = this.radius * Math.sin(2 * ((_loc6_ + 6) % this.optionCount) / this.optionCount * Math.PI) + this.turner.y;
            _loc1_.x -= _loc1_.width >> 1;
            _loc1_.y -= _loc1_.height >> 1;
            _loc6_++;
         }
         addChild(this.btnGo = new Button("",null,100,UIManager.getMultiUISkin("ExperiencePlateBtnStart")));
         this.btnGo.x = 325;
         this.btnGo.y = 244;
         addChild(this.freeTimes = new Label(StringUtil.substitute(Globalization.getString("experienceplate.6"),10),TextFormatLib.format_0xffb932_12px));
         this.freeTimes.x = 104;
         this.freeTimes.y = 510;
         addChild(this.goldTimes = new Label(StringUtil.substitute(Globalization.getString("experienceplate.7"),10),TextFormatLib.format_0xffb932_12px));
         this.goldTimes.x = this.freeTimes.x + 230;
         this.goldTimes.y = this.freeTimes.y;
         var _loc7_:Date = StringToDate.parseTimeStrToDate(XmlManager.roulette.elements()[0].@startTime.toString());
         var _loc8_:Date = StringToDate.parseTimeStrToDate(XmlManager.roulette.elements()[0].@closeTime.toString());
         var _loc9_:String = StringUtil.substitute(Globalization.getString("prize.5"),_loc7_.getFullYear(),this.twoLenStr(_loc7_.getMonth() + 1),this.twoLenStr(_loc7_.getDate()),_loc7_.getHours(),this.twoLenStr(_loc7_.getMinutes()),this.twoLenStr(_loc7_.getSeconds()));
         var _loc10_:String = StringUtil.substitute(Globalization.getString("prize.5"),_loc8_.getFullYear(),this.twoLenStr(_loc8_.getMonth() + 1),this.twoLenStr(_loc8_.getDate()),_loc8_.getHours(),this.twoLenStr(_loc8_.getMinutes()),this.twoLenStr(_loc8_.getSeconds()));
         addChild(_loc2_ = new Label(StringUtil.substitute(Globalization.getString("experienceplate.33"),_loc9_,_loc10_),TextFormatLib.format_0xFFF000_12px));
         _loc2_.x = 30;
         _loc2_.y = this.goldTimes.y + 25;
         addChild(this.batchBtn = new ImgButton(UIManager.getMultiUISkin("ExperiencePlateBtnBatch")));
         this.batchBtn.x = 505;
         this.batchBtn.y = 420;
         addChild(this.helpBtn = new Button("",null,80,UIManager.getMultiUISkin("soul_Help_button")));
         this.helpBtn.x = 545;
         this.helpBtn.y = 470;
         addChild(this.btnImmediate = new Button("停",null,70));
         this.btnImmediate.x = 300;
         this.btnImmediate.y = 530;
         this.btnImmediate.visible = false;
         AppFacade.instance.registerMediator(new ExperiencePlateMediator(ExperiencePlateMediator.NAME,this));
      }
      
      public function beginTurn() : void
      {
         this.perTurnRadius = this.perTurnRadiusMax;
         this.endRadiusValue = -1;
         this.currentRadiusValue = this.turner.rotation = 0;
         this.beginEnd = false;
         this.addEventListener(Event.ENTER_FRAME,this.doTurn);
      }
      
      public function endTurn(param1:int, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.endRadiusValue = -1;
            this.beginEnd = false;
            if(param1 != -1)
            {
               this.turner.rotation = param1;
            }
            this.removeEventListener(Event.ENTER_FRAME,this.doTurn);
            return;
         }
         this.beginEnd = true;
         this.endRadiusValue = param1;
      }
      
      private function doTurn(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         this.currentRadiusValue += this.perTurnRadius;
         this.currentRadiusValue %= 360;
         if(this.beginEnd && this.perTurnRadius > 1)
         {
            this.perTurnRadius -= 0.4;
            this.perTurnRadius = Math.max(this.perTurnRadius,this.minSpeed);
            _loc3_ = this.perTurnRadius == this.minSpeed;
            _loc4_ = int(this.endRadiusValue + 360 - this.currentRadiusValue) % 360;
            if(_loc3_ && _loc4_ < 30)
            {
               this.perTurnRadius = 1;
            }
         }
         this.turner.rotation = this.currentRadiusValue;
         if(this.endRadiusValue == -1)
         {
            return;
         }
         var _loc2_:Number = Math.abs(this.currentRadiusValue - this.endRadiusValue);
         if(this.perTurnRadius == 1 && _loc2_ <= 1)
         {
            this.turner.rotation = this.endRadiusValue;
            this.endRadiusValue = -1;
            this.beginEnd = false;
            this.currentRadiusValue = (this.currentRadiusValue >> 0) % 360;
            this.removeEventListener(Event.ENTER_FRAME,this.doTurn);
            this.dispatchEvent(new Event("ExperiencePlateTurnEnd"));
         }
      }
      
      public function playEffect(param1:int = -1) : void
      {
         var _loc2_:Point = null;
         var _loc4_:Sprite = null;
         if(param1 == -1)
         {
            _loc2_ = new Point(this.btnGo.x + 3,this.btnGo.y + 60);
         }
         else
         {
            _loc4_ = this.roundObjs[param1] as Sprite;
            _loc2_ = new Point(_loc4_.x + (_loc4_.width >> 1) - 30,_loc4_.y + (_loc4_.height >> 1));
         }
         this._grainMove = new GrainMove(0,"grainBlue");
         this._grainMove.addEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         var _loc3_:Point = this.localToGlobal(_loc2_);
         this._grainMove.setGrain(_loc3_,new Point(Core.stgW - 300,Core.stgH - 12),15,12,1.2,60,80);
      }
      
      public function twoLenStr(param1:int) : String
      {
         var _loc2_:String = "00" + param1;
         return _loc2_.substring(_loc2_.length - 2);
      }
      
      protected function grainMoveComplete(param1:Event) : void
      {
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ExperiencePlateMediator.NAME);
         super.dispose();
      }
      
      override public function get posWidth() : Number
      {
         return 670;
      }
      
      override public function reLocation() : void
      {
         super.reLocation();
         this.x += 38;
      }
   }
}

