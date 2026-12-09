package copy.ui.copyGroup
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CopyMainUI extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _iconBg:UISkin;
      
      public var icon:Icon;
      
      private var _groupNameBg:UISkin;
      
      public var groupName:Label;
      
      private var _surplusNumLabel:Label;
      
      public var surplusNum:Label;
      
      public var addNumBtn:Button;
      
      public var againBtn:Button;
      
      public function CopyMainUI()
      {
         super();
         this._bg = UIManager.getUISkin("bg_v5");
         this._bg.width = 257;
         this._bg.height = 76;
         this.addChild(this._bg);
         this._iconBg = UIManager.getUISkin("pane_bg_light");
         this._iconBg.width = 109;
         this._iconBg.height = 74;
         this._iconBg.x = 2;
         this._iconBg.y = 1;
         this.addChild(this._iconBg);
         this.icon = new Icon();
         this.icon.x = 7;
         this.icon.y = 6;
         this.addChild(this.icon);
         this._groupNameBg = UIManager.getUISkin("text_bg_10");
         this._groupNameBg.width = 99;
         this._groupNameBg.height = 18;
         this._groupNameBg.x = 7;
         this._groupNameBg.y = 50;
         this.addChild(this._groupNameBg);
         this.groupName = new Label("",TextFormatLib.format_0xFFED89_12px,null,true);
         this.groupName.x = 10;
         this.groupName.y = 50;
         this.groupName.autoSize = "center";
         this.groupName.width = 93;
         this.addChild(this.groupName);
         this._surplusNumLabel = new Label(Globalization.getString("copy.52"),TextFormatLib.format_verdana_0xffed89_14px);
         this._surplusNumLabel.x = 116;
         this._surplusNumLabel.y = 10;
         this.addChild(this._surplusNumLabel);
         this.surplusNum = new Label("",TextFormatLib.format_Verdana_0x00FF00_18px);
         this.surplusNum.x = this._surplusNumLabel.x + this._surplusNumLabel.width;
         this.surplusNum.y = 6;
         this.addChild(this.surplusNum);
         this.addNumBtn = new Button(Globalization.getString("copy.53"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.addNumBtn.x = 112;
         this.addNumBtn.y = 39;
         this.addChild(this.addNumBtn);
         this.addNumBtn.addEventListener(MouseEvent.CLICK,this.onAddNumHandler);
         this.againBtn = new Button(Globalization.getString("copy.54"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.againBtn.x = this.addNumBtn.x + this.addNumBtn.width + 10;
         this.againBtn.y = 39;
         this.addChild(this.againBtn);
         this.againBtn.addEventListener(MouseEvent.CLICK,this.onAgainHandler);
      }
      
      private function onAddNumHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("addCoin"));
      }
      
      private function onAgainHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("rechallenge"));
      }
      
      public function updateData(param1:String, param2:String, param3:int) : void
      {
         this.icon.setData(param1);
         this.groupName.text = param2;
         this.surplusNum.text = param3.toString();
      }
   }
}

