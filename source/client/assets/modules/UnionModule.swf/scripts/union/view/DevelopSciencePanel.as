package union.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.union.proxys.GuildScience;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class DevelopSciencePanel extends PopUpWindow
   {
      
      public static const NAME:String = "DevelopSciencePanel";
      
      private var _dayMaxNum:int;
      
      private var _dayCurNum:int;
      
      private var scienceNameTF:Label;
      
      private var progressTF:Label;
      
      private var inputTxt:TextInput;
      
      public function DevelopSciencePanel()
      {
         super(300,180);
         this.title = Globalization.getString("seeObj.11");
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.width = 280;
         _loc1_.height = 30;
         _loc1_.x = 8;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg");
         _loc2_.width = 280;
         _loc2_.height = 60;
         _loc2_.y = 40;
         _loc2_.x = 8;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("guildScience.15"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 65;
         _loc3_.y = 4;
         pane.addChild(_loc3_);
         this.scienceNameTF = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.scienceNameTF.x = 175;
         this.scienceNameTF.y = 4;
         pane.addChild(this.scienceNameTF);
         var _loc4_:ImgButton = new ImgButton(UIManager.getMultiUISkin("minus"));
         _loc4_.x = 40;
         _loc4_.y = 50;
         _loc4_.addEventListener(MouseEvent.CLICK,this.downBellyHandler);
         pane.addChild(_loc4_);
         this.inputTxt = new TextInput("0",70,TextFormatLib.format_0xfff5ce_12px);
         this.inputTxt.filters = [FilterLib.glow_0x272727];
         this.inputTxt.x = 75;
         this.inputTxt.y = 50;
         this.inputTxt.restrict = "0-9";
         this.inputTxt.addEventListener(Event.CHANGE,this.onInputTextHandler);
         pane.addChild(this.inputTxt);
         var _loc5_:ImgButton = new ImgButton(UIManager.getMultiUISkin("plus"));
         _loc5_.x = 160;
         _loc5_.y = 50;
         _loc5_.addEventListener(MouseEvent.CLICK,this.upBellyHandler);
         pane.addChild(_loc5_);
         var _loc6_:Button = new Button(Globalization.getString("guildScience.16"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         _loc6_.x = 195;
         _loc6_.y = 50;
         _loc6_.setTextOffset(0,-2);
         _loc6_.addEventListener(MouseEvent.CLICK,this.setMaxHandler);
         pane.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("guildScience.17"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 60;
         _loc7_.y = 77;
         pane.addChild(_loc7_);
         this.progressTF = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,[FilterLib.glow_0x272727]);
         this.progressTF.x = 120;
         this.progressTF.y = 77;
         this.progressTF.width = 120;
         this.progressTF.height = 20;
         pane.addChild(this.progressTF);
         var _loc8_:Button = new Button(Globalization.queding,null,80);
         _loc8_.x = 60;
         _loc8_.y = 105;
         _loc8_.addEventListener(MouseEvent.CLICK,this.confirmDevHandler);
         pane.addChild(_loc8_);
         var _loc9_:Button = new Button(Globalization.quxiao,null,80);
         _loc9_.x = 170;
         _loc9_.y = 105;
         _loc9_.addEventListener(MouseEvent.CLICK,this.cancelDevHandler);
         pane.addChild(_loc9_);
      }
      
      private function setInputText(param1:int) : void
      {
         if(param1 >= this._dayMaxNum - this._dayCurNum)
         {
            param1 = this._dayMaxNum - this._dayCurNum;
         }
         if(param1 <= 0)
         {
            param1 = 0;
         }
         this.inputTxt.text = String(param1);
      }
      
      private function onInputTextHandler(param1:Event) : void
      {
         this.setInputText(int(this.inputTxt.text));
      }
      
      public function setData(param1:int, param2:int, param3:GuildScience, param4:uint) : void
      {
         this._dayMaxNum = param1;
         this._dayCurNum = param2;
         this.progressTF.text = param2 + "/" + param1;
         this.scienceNameTF.text = param3.name;
      }
      
      private function setMaxHandler(param1:MouseEvent) : void
      {
         this.setInputText(this._dayMaxNum - this._dayCurNum);
      }
      
      private function upBellyHandler(param1:MouseEvent) : void
      {
         this.setInputText(int(this.inputTxt.text) + 100);
      }
      
      private function downBellyHandler(param1:MouseEvent) : void
      {
         this.setInputText(int(this.inputTxt.text) - 100);
      }
      
      private function cancelDevHandler(param1:MouseEvent) : void
      {
         close();
      }
      
      private function confirmDevHandler(param1:MouseEvent) : void
      {
         if(int(this.inputTxt.text) == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("science.7"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().userData.belly_num < int(this.inputTxt.text))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("science.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILDSCIENCE_DEVELOP,int(this.inputTxt.text));
         close();
      }
   }
}

