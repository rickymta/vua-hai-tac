package user.view.userInfoBox
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class MovementAddMC extends PopUpWindow
   {
      
      public static const CONFIRM_ADDMOVEMENT:String = "confirmAddMovement";
      
      public static const NAME:String = "user.view.userInfoBox.MovementAddMC";
      
      private var _maxMovement:Number = 0;
      
      private var _vip:int;
      
      private var _currentMovement:Number = 0;
      
      private var _canBuyMovement:int;
      
      private var input_num:TextInput;
      
      private var btn_add:Button;
      
      private var btn_reduce:Button;
      
      private var btn_max:Button;
      
      private var label_movement:Label;
      
      private var txt_movement:Label;
      
      private var txt_cost:Label;
      
      private var btn_ok:Button;
      
      private var btn_cancel:Button;
      
      public function MovementAddMC()
      {
         super(286,186);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.setSize(272,82);
         pane.addChild(_loc1_);
         this.input_num = new TextInput("0",92,TextFormatLib.format_0xFFFFFF_12px);
         this.input_num.x = 40;
         this.input_num.y = 42;
         this.input_num.restrict = "0-9";
         pane.addChild(this.input_num);
         this.btn_reduce = new Button("",null,23,UIManager.getMultiUISkin("minus"));
         this.btn_reduce.x = 135;
         this.btn_reduce.y = 40;
         pane.addChild(this.btn_reduce);
         this.btn_add = new Button("",null,23,UIManager.getMultiUISkin("plus"));
         this.btn_add.x = 165;
         this.btn_add.y = 40;
         pane.addChild(this.btn_add);
         this.btn_max = new Button(Globalization.getString("user.2"),null,62,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_max.setTextOffset(0,-2);
         this.btn_max.x = 194;
         this.btn_max.y = 40;
         pane.addChild(this.btn_max);
         this.label_movement = new Label(Globalization.getString("user.5"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.label_movement.x = 62;
         this.label_movement.y = 8;
         pane.addChild(this.label_movement);
         this.txt_movement = new Label("",TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.txt_movement.x = 174;
         this.txt_movement.y = 8;
         pane.addChild(this.txt_movement);
         this.txt_cost = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.txt_cost.x = 86;
         this.txt_cost.y = 86;
         pane.addChild(this.txt_cost);
         this.btn_ok = new Button(Globalization.queding,null,78);
         this.btn_ok.x = 42;
         this.btn_ok.y = 110;
         pane.addChild(this.btn_ok);
         this.btn_cancel = new Button(Globalization.quxiao,null,78);
         this.btn_cancel.x = 152;
         this.btn_cancel.y = 110;
         pane.addChild(this.btn_cancel);
         this.btn_ok.addEventListener(MouseEvent.CLICK,this.clickOkHandler);
         this.btn_cancel.addEventListener(MouseEvent.CLICK,this.clickCancelHandler);
         this.btn_reduce.addEventListener(MouseEvent.CLICK,this.reduceBloodHandler);
         this.btn_add.addEventListener(MouseEvent.CLICK,this.addExecutionHandler);
         this.btn_max.addEventListener(MouseEvent.CLICK,this.addToMaxHandler);
         this.input_num.addEventListener(Event.CHANGE,this.changeExecutionHandler);
      }
      
      private function changeExecutionHandler(param1:Event) : void
      {
         this.updateContent(int(this.input_num.text));
      }
      
      public function setData(param1:Number, param2:Number, param3:int, param4:int) : void
      {
         this._maxMovement = param2;
         this._currentMovement = param1;
         this._vip = param3;
         this._canBuyMovement = VIPManager.instance.getVIPDataByVIP(param3).getTodayMaxBuyExecutionNum() - param4;
         this.txt_movement.text = this._canBuyMovement.toString();
         this.updateContent(1);
      }
      
      private function addToMaxHandler(param1:MouseEvent) : void
      {
         this.updateContent(this._maxMovement - this._currentMovement);
      }
      
      private function reduceBloodHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.input_num.text) - 1;
         if(this._currentMovement == this._maxMovement)
         {
            _loc2_ = 0;
         }
         else if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         this.updateContent(_loc2_);
      }
      
      private function addExecutionHandler(param1:MouseEvent) : void
      {
         this.updateContent(int(this.input_num.text) + 1);
      }
      
      private function updateContent(param1:Number) : void
      {
         var _loc4_:Number = this._maxMovement - this._currentMovement;
         var _loc2_:Number = this._canBuyMovement > _loc4_ ? _loc4_ : this._canBuyMovement;
         if(_loc2_ < param1)
         {
            param1 = _loc2_;
         }
         param1 = param1 < 0 ? 0 : param1;
         this.input_num.text = param1.toString();
         var _loc3_:VIPData = VIPManager.instance.getVIPDataByVIP(this._vip);
         this.txt_cost.text = StringUtil.substitute(Globalization.getString("user.4"),_loc3_.getBuyExecutionNeedGold(param1));
      }
      
      private function clickCancelHandler(param1:MouseEvent) : void
      {
         close();
      }
      
      private function clickOkHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(CONFIRM_ADDMOVEMENT,false,false,this.input_num.text));
      }
   }
}

