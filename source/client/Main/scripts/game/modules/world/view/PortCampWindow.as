package game.modules.world.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.guide.view.GuideArrow;
   import game.modules.world.mediator.PortCampWindowMediator;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.TitleInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   
   public class PortCampWindow extends PopUpWindow
   {
      
      private var labelzhenyin:TitleInfo;
      
      private var labellevel:TitleInfo;
      
      private var btnIn:Button;
      
      private var cBtnIn:UISprite;
      
      private var btnGoIn:Button;
      
      private var tileBmp:AutoLoadBmp;
      
      private var portid:int;
      
      public var lbl:Label;
      
      public var textbg:UISkin;
      
      public var lblCondition:Label;
      
      public var titlebg:UISkin;
      
      private var isLook:Boolean;
      
      public function PortCampWindow()
      {
         super(236,337);
         this.init();
         AppFacade.instance.registerMediator(new PortCampWindowMediator(null,this));
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         addChild(_loc1_);
         _loc1_.setSize(221,125);
         _loc1_.y = 32;
         _loc1_.x = 7;
         this.titlebg = UIManager.getUISkin("formation_bg");
         this.titlebg.setSize(196 + 4,106 + 4);
         addChild(this.titlebg);
         this.labelzhenyin = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.labellevel = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.labelzhenyin.titleText = Globalization.suoshuzhenyin;
         this.labellevel.titleText = Globalization.qianrudengji;
         this.labelzhenyin.infoW = 220;
         this.labellevel.infoW = 220;
         addChild(this.labelzhenyin);
         addChild(this.labellevel);
         this.textbg = UIManager.getUISkin("text_bg");
         this.textbg.setSize(223,59);
         addChild(this.textbg);
         this.lbl = new Label(Globalization.qianrutiaojian,TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl);
         this.lbl.x = 108;
         this.lbl.y = 246;
         this.lblCondition = new Label("",TextFormatLib.format_0xfff5ce_12px);
         this.lblCondition.wordWrap = true;
         this.lblCondition.multiline = true;
         this.lblCondition.width = 203;
         addChild(this.lblCondition);
         this.labelzhenyin.y = _loc1_.y + _loc1_.height + 5;
         this.labellevel.y = this.labelzhenyin.y + 35;
         this.textbg.y = this.labellevel.y + 35;
         this.labelzhenyin.x = this.labellevel.x = 5;
         this.cBtnIn = new UISprite();
         addChild(this.cBtnIn);
         this.btnIn = new Button(Globalization.qianru,null,80);
         this.cBtnIn.addChild(this.btnIn);
         this.btnIn.x = 115;
         this.btnIn.y = 295;
         this.btnGoIn = new Button(Globalization.getString("Gl.111"),null,80);
         addChild(this.btnGoIn);
         this.btnGoIn.x = 33;
         this.btnGoIn.y = 295;
         this.tileBmp = new AutoLoadBmp();
         addChild(this.tileBmp);
         this.tileBmp.x = _loc1_.x + 12;
         this.tileBmp.y = _loc1_.y + 10;
         this.btnGoIn.addEventListener(MouseEvent.CLICK,this.clickgoin);
         this.btnIn.addEventListener(MouseEvent.CLICK,this.movein);
         this.titlebg.x = 17;
         this.titlebg.y = 40;
         this.lblCondition.x = 12;
         this.lblCondition.y = 251;
         this.lbl.x = 87;
         this.lbl.y = 233;
         this.textbg.x = 5;
         this.textbg.y = 232;
      }
      
      private function checkGuide() : void
      {
         if(GuideManager.getInstance().isGuide(Step.PORT))
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this,Globalization.getString("Gl.112"),[this.btnGoIn.x - 5,this.btnGoIn.y + this.btnGoIn.height / 2]]);
         }
      }
      
      private function closeGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      private function checkMoveInshow() : void
      {
         this.btnIn.visible = true;
         var _loc1_:XML = WordMapUtil.getSeaPortItem(this.portid);
         var _loc2_:XML = WordMapUtil.getSeaPortItem(MainData.getInstance().userData.curSeaPort);
         var _loc3_:int = _loc2_ ? int(_loc2_.@townId) : -1;
         if(MainData.getInstance().userData.curSeaPort == this.portid)
         {
            this.btnIn.visible = false;
         }
         else if(_loc3_ != int(_loc1_.@townId))
         {
            if(MainData.getInstance().cityData.alreadyGoInTown(int(_loc1_.@townId)))
            {
               this.btnIn.visible = false;
            }
            else
            {
               this.btnIn.visible = false;
            }
         }
         if(this.isLook)
         {
            this.btnIn.visible = false;
         }
         if(this.btnIn.visible)
         {
            this.btnGoIn.x = 33;
         }
         else
         {
            this.btnGoIn.x = 82;
         }
      }
      
      private function movein(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc2_:XML = WordMapUtil.getSeaPortItem(this.portid);
         var _loc4_:int = MainData.getInstance().userData.last_town_id;
         if(WordMapUtil.isMovedLocked())
         {
            _loc3_ = Globalization.getString("Globalization.264");
         }
         if(_loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_MOVEINPORT,this.portid);
         close();
      }
      
      private function clickgoin(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_SEAPORT,this.portid);
         close();
      }
      
      override public function show(param1:Object) : void
      {
         this.isLook = param1.isLook;
         this.portid = param1.id;
         var _loc2_:XML = WordMapUtil.getSeaPortItem(this.portid);
         var _loc3_:XML = WordMapUtil.getTownForPort(this.portid);
         if(WordMapUtil.isRobPort(this.portid))
         {
            this.labelzhenyin.contentText = Globalization.qita;
         }
         else
         {
            this.labelzhenyin.contentText = WordMapUtil.typeToCampName(WordMapUtil.getSeaPortItem(this.portid).@type);
         }
         var _loc4_:Array = _loc3_.@conditionDesc.split("|");
         if(_loc4_.length > 1)
         {
            _loc4_.shift();
         }
         this.lblCondition.text = _loc4_[0];
         this.labellevel.contentText = _loc3_.@moveLevel;
         title = _loc2_.@portName;
         this.tileBmp.setUrl(UrlManager.getHarBourTile(_loc2_.@iconId));
         this.checkMoveInshow();
         this.checkGuide();
      }
      
      override public function dispose() : void
      {
         this.closeGuide();
         AppFacade.instance.removeMediator(PortCampWindowMediator.NAME);
         super.dispose();
      }
   }
}

