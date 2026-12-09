package expeditionWord.view
{
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExpeditionWordBatchTansuoWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ExpeditionWordBatchTansuoWindow";
      
      public static var _obj:Object = {};
      
      private var _input:TextField;
      
      private var _goldTip:Label;
      
      private var _gold:int;
      
      private var _times:int;
      
      private var _callBack:Function;
      
      public function ExpeditionWordBatchTansuoWindow(param1:int, param2:Function = null)
      {
         super(306,175);
         isLive = true;
         title = Globalization.getString("expeditionWorld.76");
         this._callBack = param2;
         this._times = param1;
         var _loc3_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc3_.x = 6;
         _loc3_.y = 30;
         _loc3_.setSize(292,136);
         var _loc4_:Label = addChild(new Label(Globalization.getString("expeditionWorld.75"),TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc5_:Label = addChild(new Label(Globalization.getString("DigTreasure.13"),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc4_.x = 60;
         _loc5_.x = 212;
         _loc4_.y = _loc5_.y = 50;
         var _loc6_:UISkin = addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
         _loc6_.x = 128;
         _loc6_.y = 50;
         _loc6_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 128;
         this._input.y = 51;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         var _loc7_:TextFormat = new TextFormat("Verdana",14,16777215);
         this._input.defaultTextFormat = _loc7_;
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.text = param1 + "";
         this._input.addEventListener(Event.CHANGE,this.textInputHandler);
         this._input.addEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goldTip.x = 14;
         this._goldTip.y = 86;
         this._goldTip.autoSize = TextFieldAutoSize.CENTER;
         this._goldTip.width = 277;
         var _loc8_:Button = addChild(new Button(Globalization.getString("Globalization.37"),null,80)) as Button;
         _loc8_.x = 60;
         var _loc9_:Button = addChild(new Button(Globalization.getString("Globalization.38"),null,80)) as Button;
         _loc9_.x = 168;
         _loc8_.y = _loc9_.y = 120;
         _loc8_.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
         _loc9_.addEventListener(MouseEvent.CLICK,this.onCancelClick);
         this.checkInput();
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         if(this._gold > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldBoatStr.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this._times < 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.77"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         _obj.num = int(this._input.text);
         this._callBack(_obj.num,this._gold);
         close();
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         close();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
         this.checkInput();
      }
      
      private function checkInput() : void
      {
         var allGold:int;
         var xml:XML;
         var cost:Array;
         var vipLv:int;
         var xmlVip:XML;
         var num:int = 0;
         var max:int = 0;
         var i:int = 0;
         num = int(this._input.text);
         max = this._times;
         if(num < 1)
         {
            num = 1;
         }
         else if(num > max)
         {
            num = max;
         }
         this._input.text = num.toString();
         allGold = 0;
         xml = XmlManager.strongWorldXml.children()[0];
         cost = String(xml.@buyChestCost).split(",");
         vipLv = int(MainData.getInstance().userData.vip);
         xmlVip = XmlManager.vipConfing.elements().(@level == vipLv)[0];
         i = 1;
         while(i <= num)
         {
            if(int(xmlVip.@expeditionNum) - (max - i + 1) > cost.length - 1)
            {
               allGold += int(String(cost[cost.length - 1]).split("|")[1]);
            }
            else
            {
               allGold += int(String(cost[int(xmlVip.@expeditionNum) - (max - i + 1)]).split("|")[1]);
            }
            i++;
         }
         this._gold = allGold;
         this._goldTip.htmlText = StringUtil.substitute(Globalization.getString("expeditionWorld.78"),num,this._gold);
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function textInputHandler(param1:Event) : void
      {
         this.checkInput();
      }
      
      override public function show(param1:Object) : void
      {
         this.checkInput();
      }
      
      override public function dispose() : void
      {
         this._input.removeEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.removeEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.removeEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         super.dispose();
      }
   }
}

