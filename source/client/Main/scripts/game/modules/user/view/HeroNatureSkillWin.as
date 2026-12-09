package game.modules.user.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.mediator.HeroNatureSkillMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.AlertWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class HeroNatureSkillWin extends PopUpWindow
   {
      
      public static const NAME:String = "HeroNatureSkillWin";
      
      private var natrueSkill:HeroNatureSkillSlot;
      
      private var txt_natrueSkill:Label;
      
      private var txt_needPetLv:Label;
      
      private var txt_needPetGrowUp:Label;
      
      private var txt_cost:Label;
      
      private var txt_suc_rate:Label;
      
      private var btn_up:Button;
      
      private var btn_help:ImgButton;
      
      private var pro_suc:ProgressBar;
      
      private var lbl_tiaojian:Label;
      
      private var lbl_cost:Label;
      
      private var preMC:HeroNatureSkillUpMC;
      
      private var nextMC:HeroNatureSkillUpMC;
      
      private var hasEnoughItem:Boolean = true;
      
      private var tips:String = "";
      
      private var heroSkillData:HeroNatureSkillData;
      
      private var model:HeroDetailData;
      
      private var xmlSkillUp:XML;
      
      public function HeroNatureSkillWin()
      {
         var _loc1_:UISkin = null;
         super(550,433);
         title = Globalization.getString("petSys.123");
         _loc1_ = UIManager.getUISkin("pet_natureSkill_upbg");
         _loc1_.setSize(540,387);
         _loc1_.x = -3;
         pane.addChild(_loc1_);
         this.natrueSkill = new HeroNatureSkillSlot(UIManager.getUISkin("pet_natureSkill_bg"));
         this.natrueSkill.x = 245;
         this.natrueSkill.y = 12;
         pane.addChild(this.natrueSkill);
         this.txt_natrueSkill = createLabel("",210,48,100,pane,"center",TextFormatLib.format_0xFFB932_14px);
         this.preMC = new HeroNatureSkillUpMC(HeroNatureSkillUpMC.TYPE1);
         this.preMC.x = 15;
         this.preMC.y = 30;
         pane.addChild(this.preMC);
         this.nextMC = new HeroNatureSkillUpMC(HeroNatureSkillUpMC.TYPE2);
         this.nextMC.x = 326;
         this.nextMC.y = 30;
         pane.addChild(this.nextMC);
         this.lbl_tiaojian = createLabel(Globalization.getString("user.23"),210,74,100,pane,"center",TextFormatLib.cyanBlue_12px);
         this.txt_needPetLv = createLabel("",221,94,0,pane,"left",TextFormatLib.format_0xFFED89_12px);
         this.txt_needPetGrowUp = createLabel("",221,116,0,pane,"left",TextFormatLib.format_0xFFED89_12px);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.width = 60;
         _loc1_.x = 232;
         _loc1_.y = 140;
         pane.addChild(_loc1_);
         var _loc2_:UISprite = new UISprite();
         pane.addChild(_loc2_);
         this.lbl_cost = createLabel(Globalization.getString("horn.10"),210,190,100,pane,"center",TextFormatLib.format_0xffed89_14px);
         this.txt_cost = createLabel("",210,212,100,_loc2_,"center",TextFormatLib.format_0xFFED89_12px);
         _loc2_.setToolTip(Globalization.getString("heroNatureSkillTip.9"));
         this.btn_up = new Button(Globalization.getString("Gl.15"),null,68,UIManager.getMultiUISkin("button_big"));
         this.btn_up.x = 232;
         this.btn_up.y = 344;
         pane.addChild(this.btn_up);
         this.btn_up.addEventListener(MouseEvent.CLICK,this.upHandler);
         this.btn_help = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this.btn_help.x = 432;
         this.btn_help.y = 314;
         pane.addChild(this.btn_help);
         this.btn_help.addEventListener(MouseEvent.CLICK,this.openHelpHandler);
         createLabel(Globalization.getString("petSys.125"),114,318,0,pane,"left",TextFormatLib.format_0xFFED89_12px);
         createLabel(Globalization.getString("fruitInfo.23"),212,298,112,pane,"center",TextFormatLib.format_0xFFF600_12px);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 152;
         _loc1_.x = 193;
         _loc1_.y = 322;
         pane.addChild(_loc1_);
         this.pro_suc = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),146);
         this.pro_suc.x = 196;
         this.pro_suc.y = 325;
         pane.addChild(this.pro_suc);
         this.txt_suc_rate = createLabel("",194,319,146,pane,"center",TextFormatLib.format_0x00FF00_11px);
         AppFacade.instance.registerMediator(new HeroNatureSkillMediator(this));
      }
      
      private function openHelpHandler(param1:MouseEvent) : void
      {
         var _loc2_:AlertWindow = PopUpCenter.alertWin(Globalization.getString("heroNatureSkillTip.8"),null,null,true,true,300);
         _loc2_.setTitleImageData(null);
         _loc2_.title = Globalization.getString("Gl.81");
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.heroSkillData.lv + 1;
         if(!this.hasEnoughItem)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("GroupSwitch.10"),this.tips),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(int(this.xmlSkillUp.@["limit_" + _loc2_]) > this.model.level)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("heroNatureSkillTip.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc3_:int = int(this.model.hakiInfo.xiuluo.level);
         var _loc4_:int = int(this.xmlSkillUp.@["xiuluoLevel_" + _loc2_]);
         if(_loc4_ > _loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("heroNatureSkillTip.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.heroSkillData.lv == int(this.xmlSkillUp.@maxLevel))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("heroNatureSkillTip.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_HERO_NATURE_SKILL_UP,this.model.hid);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(HeroNatureSkillMediator.NAME);
      }
      
      override public function show(param1:Object) : void
      {
         this.heroSkillData = param1.skill;
         this.model = MainData.getInstance().groupData.indexHeroByid(param1.heroId);
         this.setHeroData();
      }
      
      public function upDateHeroData(param1:int) : void
      {
         var curHeroNatureData:HeroNatureSkillData;
         var xmlSkillUp:XML = null;
         var lv:int = param1;
         var talentId:int = 0;
         if(lv > 1)
         {
            xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == model.htid)[0];
            talentId = int(xmlSkillUp.@["idLevel_" + String(lv)]);
         }
         else
         {
            talentId = int(XmlManager.heroTemplete.children().(@htid == model.htid).attribute("talentId"));
         }
         curHeroNatureData = new HeroNatureSkillData();
         curHeroNatureData.setInfo(this.model.htid,talentId);
         this.heroSkillData = curHeroNatureData;
         this.setHeroData();
      }
      
      public function setHeroData() : void
      {
         var nextLv:int;
         var skillId:int;
         var heroNextHeroData:HeroNatureSkillData;
         var items:Array;
         var len:*;
         var str:String;
         var i:int;
         var item:Array = null;
         var itemName:String = null;
         var hasNum:int = 0;
         this.xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == model.htid)[0];
         this.natrueSkill.setData(this.heroSkillData);
         this.txt_natrueSkill.text = this.heroSkillData.name;
         this.preMC.setData(this.heroSkillData);
         if(this.heroSkillData.lv == int(this.xmlSkillUp.@maxLevel))
         {
            this.btn_up.enabled = false;
            this.nextMC.levelFull();
            this.txt_suc_rate.text = "";
            this.pro_suc.updateProgressByVal(0,100);
            this.txt_cost.text = "";
            this.txt_needPetLv.text = "";
            this.txt_needPetGrowUp.text = "";
            this.lbl_cost.visible = false;
            this.lbl_tiaojian.visible = false;
            return;
         }
         nextLv = this.heroSkillData.lv + 1;
         skillId = int(this.xmlSkillUp.attribute("idLevel_" + String(nextLv)));
         heroNextHeroData = new HeroNatureSkillData();
         heroNextHeroData.setInfo(this.model.htid,skillId);
         this.nextMC.setData(heroNextHeroData,this.heroSkillData);
         items = String(this.xmlSkillUp.@["itemLevel_" + nextLv]).split(",");
         len = items.length;
         str = "";
         this.hasEnoughItem = true;
         this.tips = "";
         i = 0;
         while(i < len)
         {
            item = items[i].split("|");
            itemName = MessageReceive.getItemColorName(item[0]);
            hasNum = MainData.getInstance().bagData.userBag.numItems(item[0]);
            str += itemName + "：<font color=\'#" + (hasNum < item[1] ? "ff0000" : "00ff00") + "\'>" + hasNum + "/" + item[1] + "</font>" + "\n";
            if(this.hasEnoughItem && hasNum < item[1])
            {
               this.hasEnoughItem = false;
               if(this.tips != "")
               {
                  this.tips += "、";
               }
               this.tips += itemName;
            }
            i++;
         }
         this.txt_cost.htmlText = str;
         this.txt_needPetLv.htmlText = StringUtil.substitute(Globalization.getString("heroNatureSkillTip.5"),int(this.xmlSkillUp.@["limit_" + nextLv]));
         this.txt_needPetGrowUp.htmlText = StringUtil.substitute(Globalization.getString("heroNatureSkillTip.6"),int(this.xmlSkillUp.@["xiuluoLevel_" + nextLv]));
      }
      
      public function setSucc(param1:int) : void
      {
         var _loc2_:int = this.heroSkillData.lv + 1;
         var _loc3_:int = int(this.xmlSkillUp.@["success_" + _loc2_]) + int(this.xmlSkillUp.@["failTimes_" + _loc2_]) * param1;
         if(_loc3_ > 10000)
         {
            _loc3_ = 10000;
         }
         this.pro_suc.updateProgressByVal(_loc3_ / 100,100,true);
         this.txt_suc_rate.text = _loc3_ / 100 + "%";
         this.btn_up.enabled = true;
      }
   }
}

