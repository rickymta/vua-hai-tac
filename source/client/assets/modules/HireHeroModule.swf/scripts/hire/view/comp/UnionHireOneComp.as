package hire.view.comp
{
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UnionHireOneComp extends UISprite
   {
      
      public var userName:Label;
      
      public var headImg:ImageSelectAbleButton;
      
      private var fightForceLb:Label;
      
      private var rentNumLb:Label;
      
      private var msgLb:Label;
      
      public var selectHid:int;
      
      public var userUid:int;
      
      private var alreadylb:Label;
      
      private var haveIcon:UISkin;
      
      public var rentHeroHid:int;
      
      public var alreadyRendTime:int;
      
      public var selectBg:UISkin;
      
      public function UnionHireOneComp()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("HireUnionOneBg");
         _loc1_.x = 0;
         _loc1_.y = 0;
         addChild(_loc1_);
         this.userName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.userName.x = 30;
         this.userName.y = 0;
         this.addChild(this.userName);
         this.headImg = new ImageSelectAbleButton();
         this.headImg.x = this.userName.x;
         this.headImg.y = this.userName.y + 20;
         this.addChild(this.headImg);
         this.fightForceLb = new Label("Lv.10",TextFormatLib.format_0xff3232_12px);
         this.fightForceLb.x = 15;
         this.fightForceLb.y = this.userName.y + 73;
         this.addChild(this.fightForceLb);
         this.rentNumLb = new Label("",TextFormatLib.format_0xffffff_12px);
         this.rentNumLb.x = 15;
         this.rentNumLb.y = this.fightForceLb.y + 16;
         this.addChild(this.rentNumLb);
         this.msgLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.msgLb.x = 15;
         this.msgLb.y = this.rentNumLb.y + 16;
         this.msgLb.width = 105;
         this.msgLb.wordWrap = true;
         this.addChild(this.msgLb);
         this.alreadylb = new Label("",TextFormatLib.format_0xFF0000_12px);
         this.alreadylb.x = 0;
         this.alreadylb.y = 50;
         this.alreadylb.visible = false;
         this.haveIcon = UIManager.getUISkin("HireHaveHero");
         this.haveIcon.x = 10;
         this.haveIcon.y = 10;
         addChild(this.haveIcon);
         this.haveIcon.visible = false;
         this.selectBg = UIManager.getUISkin("select_mask_bluej");
         this.selectBg.width = 120;
         this.selectBg.height = 145;
         this.selectBg.visible = false;
         addChild(this.selectBg);
      }
      
      public function refresh(param1:Object, param2:int, param3:int) : void
      {
         this.headImg.tid = param1.htid;
         this.headImg.selectedAble = false;
         this.alreadyRendTime = param1.rent_times;
         this.rentHeroHid = param2;
         this.selectHid = param1.hid;
         this.userUid = param1.uid;
         var _loc4_:uint = uint(HeroDataUtil.indexHeroNameColor(param1.htid));
         var _loc5_:String = HeroDataUtil.indexHeroNameBytid(param1.htid);
         this.userName.text = param1.uname;
         this.fightForceLb.text = Globalization.getString("hireHero.26") + param1.fight_force;
         if(int(param1.rent_times) - param3 >= 0)
         {
            this.rentNumLb.text = Globalization.getString("hireHero.27");
         }
         else
         {
            this.rentNumLb.text = StringUtil.substitute(Globalization.getString("hireHero.28"),param3 - int(param1.rent_times),param3);
         }
         if(param1.message == "")
         {
            this.msgLb.text = Globalization.getString("hireHero.29") + Globalization.getString("hireHero.37");
         }
         else
         {
            this.msgLb.text = Globalization.getString("hireHero.29") + param1.message;
         }
         var _loc6_:String = MessageReceive.parseColor(_loc4_);
         this.headImg.setToolTip("<font color=\'" + _loc6_ + "\'>Lv." + param1.level + _loc5_ + "</font>",UISprite.RIGHT_MIDDLE);
         if(param2 == param1.hid)
         {
            this.alreadylb.visible = true;
            this.haveIcon.visible = true;
         }
         else
         {
            this.alreadylb.visible = false;
            this.haveIcon.visible = false;
         }
         this.headImg.addEventListener(MouseEvent.CLICK,this.lookHeroHandler);
      }
      
      private function lookHeroHandler(param1:MouseEvent) : void
      {
         var _loc2_:UnionHireOneComp = param1.currentTarget.parent as UnionHireOneComp;
         AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_GETHERODETAILINFO,_loc2_.selectHid);
      }
      
      override public function get width() : Number
      {
         return 120;
      }
      
      override public function get height() : Number
      {
         return 150;
      }
   }
}

