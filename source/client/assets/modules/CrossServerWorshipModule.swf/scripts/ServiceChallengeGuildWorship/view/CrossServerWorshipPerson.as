package ServiceChallengeGuildWorship.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CrossServerWorshipPerson extends UISprite
   {
      
      private var hatBg:UISkin;
      
      private var textBg:UISkin;
      
      private var titleBg:UISkin;
      
      private var liuyan:UISkin;
      
      private var icomBg:UISkin;
      
      private var personImage:UISkin;
      
      private var personImage1:UISkin;
      
      private var personImage2:UISkin;
      
      private var personImage3:UISkin;
      
      private var personImage4:UISkin;
      
      private var personImage5:UISkin;
      
      private var personImage6:UISkin;
      
      public var guildIcon:Icon;
      
      public var serverText:Label;
      
      public var personName:Label;
      
      public var liuyanContent:Label;
      
      public var changeBtn:Button;
      
      public function CrossServerWorshipPerson(param1:UISkin = null)
      {
         super();
         this.hatBg = param1 ? param1 : UIManager.getUISkin("challengeGuildWorshipUi8");
         this.hatBg.x = 75;
         this.hatBg.y = 20;
         this.addChild(this.hatBg);
         this.textBg = UIManager.getUISkin("challengeGuildWorshipUi10");
         this.textBg.x = 20;
         this.textBg.y = 63;
         this.addChild(this.textBg);
         this.serverText = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.serverText.x = 55;
         this.serverText.y = 110;
         this.serverText.width = 117;
         this.serverText.autoSize = "center";
         this.addChild(this.serverText);
         this.personName = new Label("",TextFormatLib.format_0xFFED89_14px_bold,[FilterLib.glow_0x272727]);
         this.personName.x = 55;
         this.personName.y = 80;
         this.personName.width = 117;
         this.personName.autoSize = "center";
         this.addChild(this.personName);
         this.liuyan = UIManager.getUISkin("challengeGuildWorshipUi9");
         this.liuyan.x = -5;
         this.liuyan.y = 170;
         this.addChild(this.liuyan);
         var _loc2_:Label = new Label(Globalization.getString("ChallageGuildMatch.34"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 27;
         _loc2_.y = this.liuyan.y;
         this.addChild(_loc2_);
         this.liuyanContent = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.liuyanContent.x = 30;
         this.liuyanContent.y = this.liuyan.y + 30;
         this.liuyanContent.width = 185;
         this.liuyanContent.multiline = true;
         this.liuyanContent.wordWrap = true;
         this.addChild(this.liuyanContent);
         this.changeBtn = new Button("",null,70,UIManager.getMultiUISkin("challengeGuildWorshipUi19"));
         this.changeBtn.x = 0;
         this.changeBtn.y = 247;
         this.changeBtn.setToolTip(Globalization.getString("ChallageGuildMatch.35"));
         this.addChild(this.changeBtn);
         this.changeBtn.addEventListener(MouseEvent.CLICK,this.changeHandler);
      }
      
      public function setLeaveInfo(param1:String) : void
      {
         this.liuyanContent.text = param1;
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         if(param1)
         {
            this.serverText.text = String(param1.server_name);
            this.personName.text = String(param1.team_name);
            this.liuyanContent.text = String(param1.msg);
         }
      }
      
      private function changeHandler(param1:MouseEvent) : void
      {
         var _loc2_:CrossGuildWorshipComment = new CrossGuildWorshipComment();
         PopUpCenter.addPopUp(CrossGuildWorshipComment.NAME,_loc2_,true,true);
      }
   }
}

