package ServiceChallengeGuildWorship.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class GuildWorshipPerson extends UISprite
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
      
      public function GuildWorshipPerson(param1:UISkin = null)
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
         this.icomBg = UIManager.getUISkin("icon_bg");
         this.icomBg.x = 30;
         this.icomBg.y = 73;
         this.addChild(this.icomBg);
         this.guildIcon = new Icon();
         this.guildIcon.x = 30;
         this.guildIcon.y = 68;
         this.addChild(this.guildIcon);
         this.serverText = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.serverText.x = 100;
         this.serverText.y = 80;
         this.serverText.width = 117;
         this.serverText.autoSize = "center";
         this.addChild(this.serverText);
         this.personName = new Label("",TextFormatLib.format_0xFFED89_14px_bold,[FilterLib.glow_0x272727]);
         this.personName.x = 100;
         this.personName.y = 110;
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
         this.changeBtn.x = 60;
         this.changeBtn.y = 240;
         this.changeBtn.setToolTip(Globalization.getString("ChallageGuildMatch.35"));
         this.addChild(this.changeBtn);
         this.changeBtn.addEventListener(MouseEvent.CLICK,this.changeHandler);
         this.personImage = UIManager.getUISkin("challengeGuildWorshipUi18");
         this.personImage.x = 40;
         this.personImage.y = 320;
         this.addChild(this.personImage);
         this.personImage1 = UIManager.getUISkin("challengeGuildWorshipUi17");
         this.personImage1.x = 110;
         this.personImage1.y = 320;
         this.addChild(this.personImage1);
         this.personImage2 = UIManager.getUISkin("challengeGuildWorshipUi12");
         this.personImage2.x = -34;
         this.personImage2.y = 335;
         this.addChild(this.personImage2);
         this.personImage3 = UIManager.getUISkin("challengeGuildWorshipUi16");
         this.personImage3.x = 180;
         this.personImage3.y = 335;
         this.addChild(this.personImage3);
         this.personImage4 = UIManager.getUISkin("challengeGuildWorshipUi13");
         this.personImage4.x = 4;
         this.personImage4.y = 340;
         this.addChild(this.personImage4);
         this.personImage5 = UIManager.getUISkin("challengeGuildWorshipUi14");
         this.personImage5.x = 70;
         this.personImage5.y = 348;
         this.addChild(this.personImage5);
         this.personImage6 = UIManager.getUISkin("challengeGuildWorshipUi15");
         this.personImage6.x = 125;
         this.personImage6.y = 364;
         this.addChild(this.personImage6);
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
            this.personName.text = String(param1.guild_name);
            this.liuyanContent.text = String(param1.msg);
            this.guildIcon.setData(UrlManager.getEmblemUrl(param1.current_emblem_id));
         }
      }
      
      private function changeHandler(param1:MouseEvent) : void
      {
         var _loc2_:GuildWorshipComment = new GuildWorshipComment();
         PopUpCenter.addPopUp(GuildWorshipComment.NAME,_loc2_,true,true);
      }
   }
}

