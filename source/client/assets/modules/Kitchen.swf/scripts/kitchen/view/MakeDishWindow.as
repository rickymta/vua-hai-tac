package kitchen.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import kitchen.event.DishEvent;
   import kitchen.kitchenData.DishData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class MakeDishWindow extends PopUpWindow
   {
      
      public static const WIN_NAME:String = "MakeDishWindow";
      
      public static const CHECK_BOX_UPDATE:String = "CheckBoxUpdate";
      
      private var _id:int;
      
      private var _dishIcon:Icon;
      
      private var _dishName:Label;
      
      private var _unitPrice:Label;
      
      private var _dishCost:Label;
      
      private var _dishStock:Label;
      
      private var _criticalLabel:Label;
      
      public var criticalCheck:CheckBox;
      
      private var _customMakeBtn:Button;
      
      private var _costGoldLabel:Label;
      
      private var _goldMakeBtn:Button;
      
      private var _moreCostGoldLabel:Label;
      
      private var _moreGoldMakeBtn:Button;
      
      private var _sellBtn:Button;
      
      public function MakeDishWindow()
      {
         super(279,265);
         this.isLive = true;
         var _loc1_:Sprite = new Sprite();
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(270,228);
         _loc2_.alpha = 0;
         _loc1_.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.setSize(259,146);
         _loc3_.x = 4;
         _loc1_.addChild(_loc3_);
         this._dishName = new Label("",TextFormatLib.format_0xFFB932_12px,null,true);
         this._dishName.autoSize = "center";
         this._dishName.width = 160;
         this._dishName.y = 6;
         _loc1_.addChild(this._dishName);
         var _loc4_:UISkin = UIManager.getUISkin("descBorder");
         _loc4_.setSize(244,72);
         _loc4_.x = 10;
         _loc4_.y = 30;
         _loc1_.addChild(_loc4_);
         this._dishIcon = new Icon();
         this._dishIcon.x = 16;
         this._dishIcon.y = 40;
         _loc1_.addChild(this._dishIcon);
         var _loc5_:Label = new Label(Globalization.chufangdanjia,TextFormatLib.format_0xFFB932_12px);
         _loc5_.x = 85;
         _loc5_.y = 34;
         _loc1_.addChild(_loc5_);
         this._unitPrice = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this._unitPrice.autoSize = "center";
         this._unitPrice.x = 125;
         this._unitPrice.y = 34;
         this._unitPrice.width = 90;
         _loc1_.addChild(this._unitPrice);
         var _loc6_:UISkin = UIManager.getUISkin("line2");
         _loc6_.width = 184;
         _loc6_.x = 66;
         _loc6_.y = 54;
         _loc1_.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.chufangchengben,TextFormatLib.format_0xFFB932_12px);
         _loc7_.x = 85;
         _loc7_.y = 57;
         _loc1_.addChild(_loc7_);
         this._dishCost = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,null,false);
         this._dishCost.autoSize = "center";
         this._dishCost.x = 125;
         this._dishCost.y = 57;
         this._dishCost.width = 90;
         _loc1_.addChild(this._dishCost);
         var _loc8_:UISkin = UIManager.getUISkin("line2");
         _loc8_.width = 184;
         _loc8_.x = 66;
         _loc8_.y = 76;
         _loc1_.addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.chufangkucun,TextFormatLib.format_0xFFB932_12px);
         _loc9_.x = 85;
         _loc9_.y = 80;
         _loc1_.addChild(_loc9_);
         this._dishStock = new Label("",TextFormatLib.format_0x00FF00_12px_center_verdana,null,false);
         this._dishStock.autoSize = "center";
         this._dishStock.x = 125;
         this._dishStock.y = 80;
         this._dishStock.width = 90;
         _loc1_.addChild(this._dishStock);
         this.criticalCheck = new CheckBox("");
         this.criticalCheck.x = 34;
         this.criticalCheck.y = 114;
         pane.addChild(this.criticalCheck);
         this.criticalCheck.addEventListener(ButtonEvent.Button_Update,this.onCheckBoxEvent);
         var _loc10_:UISkin = UIManager.getUISkin("key_value_bg");
         _loc10_.x = 59;
         _loc10_.y = 112;
         _loc10_.width = 170;
         _loc1_.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.chufangtigaobaoji,TextFormatLib.format_0xFFB932_12px);
         _loc11_.x = 64;
         _loc11_.y = 112;
         _loc1_.addChild(_loc11_);
         this._criticalLabel = new Label("",TextFormatLib.format_0xFFF600_12px,null,false);
         this._criticalLabel.autoSize = "center";
         this._criticalLabel.x = 118;
         this._criticalLabel.y = 112;
         this._criticalLabel.width = 115;
         _loc1_.addChild(this._criticalLabel);
         this._customMakeBtn = new Button(Globalization.chufangzhizuo,null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._customMakeBtn.x = 35;
         this._customMakeBtn.y = 195;
         _loc1_.addChild(this._customMakeBtn);
         this._customMakeBtn.setTextOffset(0,-1.6);
         this._customMakeBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._sellBtn = new Button(Globalization.chufangmaichu,null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._sellBtn.x = 150;
         this._sellBtn.y = 195;
         _loc1_.addChild(this._sellBtn);
         this._sellBtn.setTextOffset(0,-1.6);
         this._sellBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._costGoldLabel = new Label(StringUtil.substitute(""),TextFormatLib.format_0xFFF600_12px,null,false);
         this._costGoldLabel.autoSize = "center";
         this._costGoldLabel.x = 25;
         this._costGoldLabel.y = 148;
         this._costGoldLabel.width = 115;
         _loc1_.addChild(this._costGoldLabel);
         this._goldMakeBtn = new Button(Globalization.chufangjinbizuocai,null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._goldMakeBtn.x = 35;
         this._goldMakeBtn.y = 168;
         _loc1_.addChild(this._goldMakeBtn);
         this._goldMakeBtn.setTextOffset(0,-1.6);
         this._goldMakeBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._moreCostGoldLabel = new Label("",TextFormatLib.format_0xFFF600_12px,null,false);
         this._moreCostGoldLabel.autoSize = "center";
         this._moreCostGoldLabel.x = 135;
         this._moreCostGoldLabel.y = 148;
         this._moreCostGoldLabel.width = 115;
         _loc1_.addChild(this._moreCostGoldLabel);
         this._moreGoldMakeBtn = new Button("",null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._moreGoldMakeBtn.x = 150;
         this._moreGoldMakeBtn.y = 168;
         _loc1_.addChild(this._moreGoldMakeBtn);
         this._moreGoldMakeBtn.setTextOffset(0,-1.6);
         this._moreGoldMakeBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
      }
      
      private function onCheckBoxEvent(param1:Event) : void
      {
         this.dispatchEvent(new Event(MakeDishWindow.CHECK_BOX_UPDATE));
      }
      
      private function setBtnStatus(param1:Button, param2:int) : void
      {
         if(param2 > 0)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param1);
            param1.filters = [];
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param1,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            param1.filters = [FilterLib.enbaleFilter];
         }
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point(0,0));
         switch(param1.target)
         {
            case this._customMakeBtn:
               this.dispatchEvent(new DishEvent(DishEvent.NORMAL_COOK_DISH,this._id,_loc2_));
               break;
            case this._goldMakeBtn:
               this.dispatchEvent(new DishEvent(DishEvent.GOLD_COOK_DISH,this._id,_loc2_));
               break;
            case this._moreGoldMakeBtn:
               this.dispatchEvent(new DishEvent(DishEvent.MORE_GOLD_COOK_DISH,this._id,_loc2_));
               break;
            case this._sellBtn:
               this.dispatchEvent(new DishEvent(DishEvent.SELL_DISH,this._id,_loc2_));
         }
      }
      
      public function setDishInfo(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:DishData = param1.dishData;
         if(_loc2_ != null)
         {
            this._id = _loc2_.dishId;
            this._dishIcon.setData(UrlManager.getKitchenDishUrl(_loc2_.dishImgUrl));
            this._dishIcon.setToolTip(_loc2_.dishDesc);
            this._dishName.htmlText = StringUtil.substitute(Globalization.getString("kitchen.32"),_loc2_.level,_loc2_.dishName);
            this._unitPrice.text = _loc2_.dishUnitPrice.toString();
            this._dishCost.text = _loc2_.dishCost.toString();
            this._dishStock.text = _loc2_.dishStockNum.toString();
            this.setBtnStatus(this._sellBtn,_loc2_.dishStockNum);
         }
         this.criticalCheck.isCheck = param1.isCheck;
         this._criticalLabel.text = StringUtil.substitute(Globalization.getString("kitchen.35"),param1.criticalGold);
         this._costGoldLabel.text = StringUtil.substitute(Globalization.getString("kitchen.34"),param1.goldOnce);
         this._moreCostGoldLabel.text = StringUtil.substitute(Globalization.getString("kitchen.34"),param1.moreGold);
         this._moreGoldMakeBtn.text = StringUtil.substitute(Globalization.getString("kitchen.33"),param1.moreGoldTimes);
         this.setBtnStatus(this._customMakeBtn,param1.surNormalTimes);
         this.setBtnStatus(this._goldMakeBtn,param1.surGoldTimes);
         this.setBtnStatus(this._moreGoldMakeBtn,param1.surGoldTimes);
         if(param1.surGoldTimes > 0)
         {
            this._goldMakeBtn.setToolTip(StringUtil.substitute(Globalization.getString("kitchen.30"),param1.surGoldTimes));
            this._moreGoldMakeBtn.setToolTip(StringUtil.substitute(Globalization.getString("kitchen.30"),param1.surGoldTimes));
         }
         else
         {
            this._goldMakeBtn.setToolTip(StringUtil.substitute(Globalization.getString("kitchen.31"),param1.surGoldTimes));
            this._moreGoldMakeBtn.setToolTip(StringUtil.substitute(Globalization.getString("kitchen.31"),param1.surGoldTimes));
         }
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
   }
}

