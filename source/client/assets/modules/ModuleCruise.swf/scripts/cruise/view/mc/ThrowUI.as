package cruise.view.mc
{
   import cruise.manager.CruiseManager;
   import cruise.proxy.CruiseProxy;
   import cruise.view.mc.component.CostItem;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ThrowUI extends Sprite
   {
      
      private var _diceEffect:MovieClip;
      
      private var _diceBtn:ImgButton;
      
      private var _throwGold:CostItem;
      
      private var _freeValue:Label;
      
      private var _goldNumValue:Label;
      
      private var _dicePoint:int;
      
      private var _selectPointBtn:ImgButton;
      
      private var _selectGold:CostItem;
      
      private var _pointContainer:Sprite;
      
      public function ThrowUI()
      {
         var _loc6_:ImgButton = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_17");
         _loc1_.setSize(564,85);
         this.addChild(_loc1_);
         this._selectPointBtn = new ImgButton(UIManager.getMultiUISkin("cruiseSelPointBtn"));
         this._selectPointBtn.x = 40;
         this._selectPointBtn.y = -43;
         this.addChild(this._selectPointBtn);
         this._selectPointBtn.addEventListener(MouseEvent.CLICK,this.onSelectPointBtn);
         this._pointContainer = new Sprite();
         this._pointContainer.x = -200;
         this._pointContainer.y = -190;
         this.addChild(this._pointContainer);
         this._pointContainer.visible = false;
         var _loc2_:UISkin = UIManager.getUISkin("cruiseSelPointBg");
         this._pointContainer.addChild(_loc2_);
         var _loc3_:int = 1;
         while(_loc3_ <= 6)
         {
            _loc6_ = new ImgButton(UIManager.getMultiUISkin("dicePointBtn" + _loc3_));
            _loc6_.name = _loc3_.toString();
            _loc6_.x = 120 + (_loc3_ - 1) * 97;
            _loc6_.y = 30;
            _loc6_.addEventListener(MouseEvent.CLICK,this.onSelectPointHandler);
            this._pointContainer.addChild(_loc6_);
            _loc3_++;
         }
         this._selectGold = new CostItem();
         this._selectGold.x = 64;
         this._selectGold.y = 54;
         this.addChild(this._selectGold);
         this._selectGold.updateGoldNum(CruiseManager.getChoosePointGold());
         this._diceBtn = new ImgButton(UIManager.getMultiUISkin("diceThrowBtn"));
         this._diceBtn.x = 175;
         this._diceBtn.y = -43;
         this.addChild(this._diceBtn);
         this._diceBtn.addEventListener(MouseEvent.CLICK,this.onDiceClick);
         this._diceEffect = AssetManager.getMc("DicePlayEffect");
         this._diceEffect.x = 210;
         this._diceEffect.gotoAndStop(31);
         this._diceEffect.addEventListener(Event.COMPLETE,this.onDicePlayComplete);
         this._throwGold = new CostItem();
         this._throwGold.x = 170;
         this._throwGold.y = 54;
         this.addChild(this._throwGold);
         var _loc4_:Label = new Label(Globalization.getString("mystreySail.2"),TextFormatLib.format_0xFFF600_14px);
         _loc4_.x = 296;
         _loc4_.y = 20;
         this.addChild(_loc4_);
         this._freeValue = new Label("",TextFormatLib.format_0x00FF00_14px);
         this._freeValue.x = 445;
         this._freeValue.y = 20;
         this.addChild(this._freeValue);
         var _loc5_:Label = new Label(Globalization.getString("mystreySail.3"),TextFormatLib.format_0xFFF600_14px);
         _loc5_.x = 296;
         _loc5_.y = 47;
         this.addChild(_loc5_);
         this._goldNumValue = new Label("",TextFormatLib.format_0x00FF00_14px);
         this._goldNumValue.x = 445;
         this._goldNumValue.y = 47;
         this.addChild(this._goldNumValue);
      }
      
      private function onSelectPointBtn(param1:MouseEvent) : void
      {
         var _loc2_:CruiseProxy = AppFacade.instance.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         if(_loc2_.surFreeTimes <= 0 && _loc2_.surGoldTimes <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("mystreySail.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this._pointContainer.visible = false;
            return;
         }
         this._pointContainer.visible = !this._pointContainer.visible;
      }
      
      private function onSelectPointHandler(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         this.dispatchEvent(new DataEvent(CruiseManager.SELECT_POINT,false,false,_loc2_.name));
      }
      
      private function onDiceClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(CruiseManager.THROW_EVENT));
      }
      
      private function onDicePlayComplete(param1:Event) : void
      {
         this._diceEffect.gotoAndStop(30 + this._dicePoint);
         this.dispatchEvent(new Event(CruiseManager.DICE_PLAY_COMPLETE));
      }
      
      public function setDicePoint(param1:int) : void
      {
         if(param1 == 0)
         {
            this._diceEffect.gotoAndStop(31);
         }
         else
         {
            this._diceEffect.gotoAndStop(30 + param1);
         }
         this.addChild(this._diceEffect);
      }
      
      public function playDice(param1:int) : void
      {
         this._dicePoint = param1;
         this._diceEffect.gotoAndPlay(1);
         this.addChild(this._diceEffect);
      }
      
      public function updateNum(param1:int, param2:int) : void
      {
         var id:int = 0;
         var topLimit:XML = null;
         var totalFreeNum:int = 0;
         var totalNum:int = 0;
         var costGold:int = 0;
         var freeTimes:int = param1;
         var goldTimes:int = param2;
         id = int(Config.TOPLIMIT_CRUISE_TIMES);
         topLimit = XmlManager.getXml("top_limit").children().(@id == id)[0];
         totalFreeNum = int(topLimit.@topLimit);
         this._freeValue.text = StringUtil.substitute(Globalization.getString("equipment.59"),freeTimes,totalFreeNum);
         this._goldNumValue.text = StringUtil.substitute(Globalization.getString("equipment.59"),goldTimes,CruiseManager.getGoldTotalTimes());
         if(freeTimes > 0)
         {
            this._throwGold.updateGoldNum(0);
            return;
         }
         totalNum = CruiseManager.getGoldTotalTimes();
         costGold = CruiseManager.getCostGoldByTimes(totalNum - goldTimes);
         this._throwGold.updateGoldNum(costGold);
      }
      
      public function setThrowBtn(param1:Boolean, param2:Boolean = false) : void
      {
         this._selectPointBtn.mouseEnabled = param1;
         this._pointContainer.mouseEnabled = param1;
         this._pointContainer.mouseChildren = param1;
         if(param1)
         {
            this._diceEffect.parent && this._diceEffect.parent.removeChild(this._diceEffect);
            this._diceEffect.gotoAndStop(1);
            this._diceBtn.mouseEnabled = true;
            this.addChild(this._diceBtn);
         }
         else if(Boolean(this._diceEffect.parent) || param2)
         {
            this._diceBtn.parent && this._diceBtn.parent.removeChild(this._diceBtn);
         }
         else
         {
            this._diceBtn.mouseEnabled = false;
            this.addChild(this._diceBtn);
         }
      }
   }
}

