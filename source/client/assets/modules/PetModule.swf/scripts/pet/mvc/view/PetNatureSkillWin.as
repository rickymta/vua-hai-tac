package pet.mvc.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.data.pet.PetSkillData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.AlertWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import pet.mvc.mc.PetNatureSkillUpMC;
   import pet.mvc.mc.SkillSlot;
   import pet.mvc.mediator.PetNatureSkillWinMediator;
   import util.Globalization;
   import util.createLabel;
   
   public class PetNatureSkillWin extends PopUpWindow
   {
      
      private var natrueSkill:SkillSlot;
      
      private var txt_natrueSkill:Label;
      
      private var txt_needPetLv:Label;
      
      private var txt_needPetGrowUp:Label;
      
      private var txt_cost:Label;
      
      private var txt_suc_rate:Label;
      
      private var preMC:PetNatureSkillUpMC;
      
      private var nextMC:PetNatureSkillUpMC;
      
      private var btn_up:Button;
      
      private var _pet:PetData;
      
      private var hasEnoughItem:Boolean = true;
      
      private var tips:String = "";
      
      private var skillUP:XML;
      
      private var nextLV:int;
      
      private var btn_help:ImgButton;
      
      private var pro_suc:ProgressBar;
      
      private var lbl_tiaojian:Label;
      
      private var lbl_cost:Label;
      
      public function PetNatureSkillWin()
      {
         super(464,400);
         title = Globalization.getString("petSys.123");
         var _loc1_:UISkin = UIManager.getUISkin("pet_natureSkill_upbg");
         _loc1_.x = -3;
         pane.addChild(_loc1_);
         this.natrueSkill = new SkillSlot(UIManager.getUISkin("pet_natureSkill_bg"),true);
         this.natrueSkill.x = 211;
         this.natrueSkill.y = 12;
         pane.addChild(this.natrueSkill);
         this.txt_natrueSkill = createLabel("",176,48,100,pane,"center",TextFormatLib.format_0xFFB932_14px);
         this.preMC = new PetNatureSkillUpMC(PetNatureSkillUpMC.TYPE1);
         this.preMC.x = 10;
         this.preMC.y = 30;
         pane.addChild(this.preMC);
         this.nextMC = new PetNatureSkillUpMC(PetNatureSkillUpMC.TYPE2);
         this.nextMC.x = 286;
         this.nextMC.y = 30;
         pane.addChild(this.nextMC);
         this.lbl_tiaojian = createLabel(Globalization.getString("user.23"),176,74,100,pane,"center",TextFormatLib.cyanBlue_12px);
         this.txt_needPetLv = createLabel("",187,94,0,pane,"left",TextFormatLib.format_0xFFED89_12px);
         this.txt_needPetGrowUp = createLabel("",187,116,0,pane,"left",TextFormatLib.format_0xFFED89_12px);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 188;
         _loc1_.y = 140;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 236;
         _loc1_.y = 140;
         pane.addChild(_loc1_);
         this.lbl_cost = createLabel(Globalization.getString("horn.10"),176,190,100,pane,"center",TextFormatLib.format_0xffed89_14px);
         this.txt_cost = createLabel("",176,212,100,pane,"center",TextFormatLib.format_0xFFED89_12px);
         this.btn_up = new Button(Globalization.getString("Gl.15"),null,68,UIManager.getMultiUISkin("button_big"));
         this.btn_up.x = 190;
         this.btn_up.y = 304;
         pane.addChild(this.btn_up);
         this.btn_up.addEventListener(MouseEvent.CLICK,this.upHandler);
         this.btn_help = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this.btn_help.x = 390;
         this.btn_help.y = 274;
         pane.addChild(this.btn_help);
         this.btn_help.addEventListener(MouseEvent.CLICK,this.openHelpHandler);
         createLabel(Globalization.getString("petSys.125"),72,278,0,pane,"left",TextFormatLib.format_0xFFED89_12px);
         createLabel(Globalization.getString("fruitInfo.23"),170,258,112,pane,"center",TextFormatLib.format_0xFFF600_12px);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 152;
         _loc1_.x = 149;
         _loc1_.y = 282;
         pane.addChild(_loc1_);
         this.pro_suc = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),146);
         this.pro_suc.x = 152;
         this.pro_suc.y = 285;
         pane.addChild(this.pro_suc);
         this.txt_suc_rate = createLabel("",152,279,146,pane,"center",TextFormatLib.format_0x00FF00_11px);
         AppFacade.instance.registerMediator(new PetNatureSkillWinMediator(this));
      }
      
      private function openHelpHandler(param1:MouseEvent) : void
      {
         var _loc2_:AlertWindow = PopUpCenter.alertWin(Globalization.getString("petSys.130"),null,null,true,true,300);
         _loc2_.setTitleImageData(null);
         _loc2_.title = Globalization.getString("Gl.81");
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         if(!this.hasEnoughItem)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("GroupSwitch.10"),this.tips),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(int(this.skillUP.@["limit_" + this.nextLV]) > this._pet.lv)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.127"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(int(this.skillUP.@["evolutionLevel_" + this.nextLV]) > this._pet.grow_up_lv)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.128"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PET_NATURESKILL_UP,this._pet.id);
      }
      
      public function setData(param1:PetData) : void
      {
         var _loc8_:Array = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         this._pet = param1;
         var _loc2_:PetSkillData = param1.getNatural_skill();
         this.natrueSkill.setData(_loc2_);
         this.txt_natrueSkill.text = _loc2_.name;
         this.preMC.setData(_loc2_);
         this.skillUP = XmlManager.pet_skill_up[param1.petModel];
         if(int(this.skillUP.@maxLevel) == param1.talent_lv)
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
         this.lbl_cost.visible = true;
         this.lbl_tiaojian.visible = true;
         this.nextLV = int(param1.talent_lv + 1);
         this.nextMC.setData(new PetSkillData({
            "id":this.skillUP.attribute("idLevel_" + this.nextLV),
            "lv":this.nextLV
         }));
         var _loc3_:Array = String(this.skillUP.@["itemLevel_" + this.nextLV]).split(",");
         var _loc4_:* = _loc3_.length;
         var _loc5_:String = "";
         this.hasEnoughItem = true;
         this.tips = "";
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc8_ = _loc3_[0].split("|");
            _loc9_ = MessageReceive.getItemColorName(_loc8_[0]);
            _loc10_ = int(MainData.getInstance().bagData.userBag.numItems(_loc8_[0]));
            _loc5_ += _loc9_ + "：<font color=\'#" + (_loc10_ < _loc8_[1] ? "ff0000" : "00ff00") + "\'>" + _loc10_ + "/" + _loc8_[1] + "</font>" + "\n";
            if(this.hasEnoughItem && _loc10_ < _loc8_[1])
            {
               this.hasEnoughItem = false;
               if(this.tips != "")
               {
                  this.tips += "、";
               }
               this.tips += _loc9_;
            }
            _loc6_++;
         }
         this.txt_cost.htmlText = _loc5_;
         this.txt_needPetLv.htmlText = StringUtil.substitute(Globalization.getString("petSys.124"),int(this.skillUP.@["limit_" + this.nextLV]));
         this.txt_needPetGrowUp.htmlText = StringUtil.substitute(Globalization.getString("petSys.129"),int(this.skillUP.@["evolutionLevel_" + this.nextLV]));
         var _loc7_:int = int(this.skillUP.@["success_" + this.nextLV]) + int(this.skillUP.@["failTimes_" + this.nextLV]) * param1.talent_lose_times;
         if(_loc7_ > 10000)
         {
            _loc7_ = 10000;
         }
         this.pro_suc.updateProgressByVal(_loc7_ / 100,100,true);
         this.txt_suc_rate.text = _loc7_ / 100 + "%";
         this.btn_up.enabled = true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetNatureSkillWinMediator.NAME);
      }
      
      override public function show(param1:Object) : void
      {
         if(int(param1[1]) == 1)
         {
            this.setData(MainData.getInstance().petDeputyData.getPetDataByPetID(param1[0].toString()));
         }
         else
         {
            this.setData(MainData.getInstance().petGroupData.getPetDataByPetID(param1[0].toString()));
         }
         super.show(param1);
      }
   }
}

