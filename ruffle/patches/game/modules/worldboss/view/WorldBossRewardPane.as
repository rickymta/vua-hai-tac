package game.modules.worldboss.view
{
   import game.manager.UIManager;
   import game.modules.worldboss.mediator.WorldBossRewardPaneMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   
   public class WorldBossRewardPane extends WindowModel
   {
      
      public var lbl1:Label;
      
      public var lbl2:Label;
      
      public var lbl3:Label;
      
      public var lbl4:Label;
      
      public var lbl5:Label;
      
      public var lbl6:Label;
      
      public var lbl7:Label;
      
      public var lbljisha:Label;
      
      public var lblsum:Label;
      
      public var lblrank:Label;
      
      public var lblname:Label;
      
      public var lblrewardshanghai:Label;
      
      public var lblrewardjisha:Label;
      
      public var txtbg1:UISkin;
      
      public var txtbg2:UISkin;
      
      public var txtbg3:UISkin;
      
      public var txtbg4:UISkin;
      
      public var txtbg5:UISkin;
      
      public var bg:UISkin;
      
      public var button:Button;
      
      public var title:UISkin;
      
      private var panebg:UISkin;
      
      public function WorldBossRewardPane()
      {
         super();
         this.init();
         this.isLive = true;
         this.allowDrag = false;
         AppFacade.instance.registerMediator(new WorldBossRewardPaneMediator(null,this));
      }
      
      public function init() : void
      {
         this.panebg = UIManager.getUISkin("win_blank");
         this.panebg.setSize(365,337);
         addChild(this.panebg);
         this.title = UIManager.getUISkin("titleTip");
         addChild(this.title);
         this.bg = UIManager.getUISkin("group_bg");
         addChild(this.bg);
         this.bg.setSize(345,213);
         this.txtbg1 = UIManager.getUISkin("text_bg");
         addChild(this.txtbg1);
         this.txtbg1.setSize(324,22);
         this.txtbg2 = UIManager.getUISkin("text_bg");
         addChild(this.txtbg2);
         this.txtbg2.setSize(324,22);
         this.txtbg3 = UIManager.getUISkin("text_bg");
         addChild(this.txtbg3);
         this.txtbg3.setSize(324,22);
         this.txtbg4 = UIManager.getUISkin("text_bg");
         addChild(this.txtbg4);
         this.txtbg4.setSize(324,44);
         this.txtbg5 = UIManager.getUISkin("text_bg");
         addChild(this.txtbg5);
         this.txtbg5.setSize(324,44);
         this.lblname = new Label("Trận đẩy lùi boss thế giới đã kết thúc",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblname);
         this.lbl1 = new Label(Globalization.getString("Gl.151"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl1);
         this.lbl2 = new Label(Globalization.getString("Gl.152"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl2);
         this.lbl3 = new Label(Globalization.getString("Gl.153"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl3);
         this.lbl4 = new Label(Globalization.getString("Gl.154"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl4);
         this.lbl5 = new Label(Globalization.getString("Gl.155"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl5);
         this.lbl7 = new Label(Globalization.getString("Gl.156"),TextFormatLib.format_0xFFED89_12px);
         addChild(this.lbl7);
         this.lbljisha = new Label(Globalization.getString("Gl.157"),TextFormatLib.format_0x00a8ff_12px);
         addChild(this.lbljisha);
         this.lblsum = new Label(Globalization.getString("Gl.152"),TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblsum);
         this.lblrank = new Label(Globalization.getString("Gl.153"),TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblrank);
         this.lblrewardshanghai = new Label(Globalization.getString("Gl.158"),TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblrewardshanghai);
         this.lblrewardshanghai.multiline = true;
         this.lblrewardshanghai.wordWrap = true;
         this.lblrewardshanghai.width = 221;
         this.lblrewardjisha = new Label("Thưởng hạ boss",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblrewardjisha);
         this.lblrewardjisha.multiline = true;
         this.lblrewardjisha.wordWrap = true;
         this.lblrewardjisha.width = 221;
         this.lbl6 = new Label(Globalization.getString("Gl.160"),TextFormatLib.format_0xFFED89_12px);
         addChild(this.lbl6);
         this.button = new Button(Globalization.getString("Gl.161"),null,80);
         addChild(this.button);
         this.lblname.x = 96;
         this.lblname.y = 34;
         this.lbljisha.x = 155;
         this.lbljisha.y = 91;
         this.lblsum.x = 98;
         this.lblsum.y = 119;
         this.bg.x = 9;
         this.bg.y = 77;
         this.txtbg1.x = 18;
         this.txtbg1.y = 89;
         this.lblrank.x = 98;
         this.lblrank.y = 148;
         this.txtbg2.x = 21;
         this.txtbg2.y = 147;
         this.lblrewardshanghai.x = 98;
         this.lblrewardshanghai.y = 176;
         this.lbl1.x = 36;
         this.lbl1.y = 91;
         this.lbl4.x = 16;
         this.lbl4.y = 176;
         this.title.x = 145;
         this.title.y = -1;
         this.txtbg4.x = 28;
         this.txtbg4.y = 229;
         this.lbl5.x = 36;
         this.lbl5.y = 231;
         this.txtbg5.x = 20;
         this.txtbg5.y = 175;
         this.lbl7.x = 99;
         this.lbl7.y = 91;
         this.txtbg3.x = 20;
         this.txtbg3.y = 118;
         this.lblrewardjisha.x = 97;
         this.lblrewardjisha.y = 231;
         this.button.x = 141;
         this.button.y = 293;
         this.lbl2.x = 35;
         this.lbl2.y = 119;
         this.lbl6.x = 129;
         this.lbl6.y = 54;
         this.lbl3.x = 35;
         this.lbl3.y = 148;
         this.showFull();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
         IconInfoMC.hide();
         super.close();
         AppFacade.instance.sendNotification(NoticeConst.CS_BOSS_LEAVEBOSS);
      }
      
      public function showFull() : void
      {
         this.button.x = 141;
         this.button.y = 293;
         this.panebg.setSize(365,337);
         this.bg.setSize(345,213);
         this.lbl5.visible = true;
         this.lblrewardjisha.visible = true;
         this.txtbg4.visible = true;
      }
      
      public function showSmall() : void
      {
         this.button.x = 141;
         this.button.y = 293 - 55;
         this.panebg.setSize(365,337 - 55);
         this.bg.setSize(345,213 - 55);
         this.lbl5.visible = false;
         this.lblrewardjisha.visible = false;
         this.txtbg4.visible = false;
      }
   }
}

