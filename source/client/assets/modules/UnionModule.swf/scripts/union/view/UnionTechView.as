package union.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.pane.TitlePane;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.utils.AutoLoadBmp;
   import mx.utils.StringUtil;
   import union.mediators.UnionTechViewMediator;
   import union.view.component.UnionTechContent;
   import union.view.component.UnionTechToolTip;
   import util.Globalization;
   
   public class UnionTechView extends UISprite
   {
      
      public var upSprite:UISprite;
      
      public var listPane:UISprite;
      
      public var bmp:AutoLoadBmp;
      
      public var scro:ScrollPane;
      
      private var bgskin1:TitlePane;
      
      private var split1:UISkin;
      
      private var split2:UISkin;
      
      private var split3:UISkin;
      
      private var split4:UISkin;
      
      public var lbluptime:UnionTechContent;
      
      public var lblcooltime:UnionTechContent;
      
      public var lblExperience:UnionTechContent;
      
      public var btnOpenVip:Button;
      
      private var headerBg:UISkin;
      
      public var buyUnionSkillPtBtn:Button;
      
      private var expLb:Label;
      
      private var upLb:Label;
      
      private var downLb:Label;
      
      private var underBg:UISkin;
      
      private var downLowLb:Label;
      
      private var lowLvExp:Label;
      
      public function UnionTechView()
      {
         super();
         this.bgskin1 = new TitlePane(Globalization.getString("Globalization.201"));
         addChild(this.bgskin1);
         this.bgskin1.x = 10;
         this.lblExperience = new UnionTechContent(170);
         addChild(this.lblExperience);
         this.lblExperience.title = Globalization.getString("unionTechSkill.5");
         this.lblExperience.x = 13;
         this.lblExperience.y = 334;
         this.underBg = UIManager.getUISkin("group_bg");
         this.underBg.x = 10;
         this.underBg.y = this.lblExperience.y + 25;
         this.underBg.width = 660;
         this.underBg.height = 60;
         addChild(this.underBg);
         this.buyUnionSkillPtBtn = new Button(Globalization.getString("unionTechSkill.12"),TextFormatLib.format_0xffed89_12px,80,UIManager.getMultiUISkin("button_big"));
         this.buyUnionSkillPtBtn.x = 40 + 170;
         this.buyUnionSkillPtBtn.y = this.underBg.y + 15 - 45;
         addChild(this.buyUnionSkillPtBtn);
         this.buyUnionSkillPtBtn.addEventListener(MouseEvent.CLICK,this.buyClickHandler);
         this.expLb = new Label(Globalization.getString("Globalization.193"),TextFormatLib.cyanBlue_12px);
         this.expLb.x = 400 - 365;
         this.expLb.y = this.underBg.y + 12 - 8;
         addChild(this.expLb);
         this.upLb = new Label(Globalization.getString("unionTechSkill.10"),TextFormatLib.white_12px);
         this.upLb.x = 475 - 365;
         this.upLb.y = this.expLb.y;
         addChild(this.upLb);
         this.downLb = new Label(Globalization.getString("unionTechSkill.11"),TextFormatLib.white_12px);
         this.downLb.x = 475 - 365;
         this.downLb.y = this.expLb.y + 18 - 3;
         addChild(this.downLb);
         this.downLowLb = new Label(Globalization.getString("unionTechSkill.16"),TextFormatLib.white_12px);
         this.downLowLb.x = 475 - 365;
         this.downLowLb.y = this.expLb.y + 36 - 5;
         addChild(this.downLowLb);
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < XmlManager.unionSkillXml.children().length())
         {
            _loc1_.push(int(XmlManager.unionSkillXml.children()[_loc2_].attribute("openlevel")));
            _loc2_++;
         }
         _loc1_.sort(Array.NUMERIC);
         var _loc3_:int = int(_loc1_[0]);
         var _loc4_:String = StringUtil.substitute(Globalization.getString("unionTechSkill.13"),_loc3_);
         this.lowLvExp = new Label(_loc4_,TextFormatLib.format_0xFF0000_18px);
         this.lowLvExp.x = 180;
         this.lowLvExp.y = 120 + 45;
         addChild(this.lowLvExp);
         if(MainData.getInstance().groupData.roleModle.level < _loc3_)
         {
            this.bgskin1.setSize(660,326 + 90);
         }
         else
         {
            this.bgskin1.setSize(660,326);
         }
         this.scro = new ScrollPane(640,285);
         addChild(this.scro);
         this.scro.x = 20;
         this.scro.y = 30;
         this.listPane = new UISprite();
         this.scro.addToPane(this.listPane);
         AppFacade.instance.registerMediator(new UnionTechViewMediator(null,this));
         this.isLive = false;
         this.changeVisible(false);
      }
      
      public function changeVisible(param1:Boolean) : void
      {
         this.lblExperience.visible = param1;
         this.buyUnionSkillPtBtn.visible = param1;
         this.expLb.visible = param1;
         this.upLb.visible = param1;
         this.downLb.visible = param1;
         this.underBg.visible = param1;
         this.lowLvExp.visible = !param1;
      }
      
      private function buyClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TO_GET_GUILDSKILL_POINT);
      }
      
      override public function dispose() : void
      {
         UnionTechToolTip.ins.hide();
         AppFacade.instance.removeMediator(UnionTechViewMediator.NAME);
         super.dispose();
      }
   }
}

