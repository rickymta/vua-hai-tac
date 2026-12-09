package pet.mvc.view.depot
{
   import game.data.pet.PetData;
   import game.data.pet.PetManager;
   import game.data.pet.PetSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.text.RichTextArea;
   import mx.utils.StringUtil;
   import pet.mvc.mc.PetQualityMC;
   import pet.mvc.mc.SkillSlot;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetQualityInfoPane extends UISprite
   {
      
      public var mc:PetQualityMC;
      
      private var mcList:Array;
      
      private var rowNum:uint = 2;
      
      private var lineNum:uint = 6;
      
      private var skillList:UIBox;
      
      private var nextSkillList:UIBox;
      
      public function PetQualityInfoPane()
      {
         var _loc1_:UISkin = null;
         var _loc3_:Label = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(191,466);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("petSys.68"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 5;
         _loc2_.y = 3;
         _loc2_.width = 180;
         addChild(_loc2_);
         this.mc = new PetQualityMC();
         this.mc.removeChildAt(0);
         addChild(this.mc);
         _loc1_ = UIManager.getUISkin("descBorder");
         _loc1_.setSize(174,143);
         _loc1_.x = 8;
         _loc1_.y = 172;
         addChild(_loc1_);
         _loc3_ = new Label(Globalization.getString("petSys.66"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = "center";
         _loc3_.x = 14;
         _loc3_.y = 180;
         _loc3_.width = 162;
         addChild(_loc3_);
         this.skillList = new UIBox();
         this.skillList.x = 14;
         this.skillList.y = 202;
         this.skillList.lineMaxChildrenNumber = 5;
         addChild(this.skillList);
         _loc1_ = UIManager.getUISkin("descBorder");
         _loc1_.setSize(174,143);
         _loc1_.x = 8;
         _loc1_.y = 318;
         addChild(_loc1_);
         _loc3_ = new Label(Globalization.getString("petSys.65"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 14;
         _loc3_.y = 326;
         _loc3_.width = 162;
         addChild(_loc3_);
         this.nextSkillList = new UIBox();
         this.nextSkillList.x = 14;
         this.nextSkillList.y = 348;
         this.nextSkillList.lineMaxChildrenNumber = 5;
         addChild(this.nextSkillList);
      }
      
      private function setSkills(param1:UIBox, param2:Array) : void
      {
         var _loc5_:SkillSlot = null;
         var _loc3_:uint = param2.length;
         param1.clearAllChild(param1);
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SkillSlot();
            _loc5_.setData(new PetSkillData({
               "id":param2[_loc4_],
               "lv":1
            }));
            param1.addChild(_loc5_);
            _loc4_++;
         }
      }
      
      public function setData(param1:PetData) : void
      {
         var _loc3_:PetData = null;
         var _loc2_:int = int(param1.canLearnSkills.length);
         this.setSkills(this.skillList,param1.canLearnSkills);
         if(param1.getPetGrowedPetID() != 0)
         {
            _loc3_ = PetManager.instance.getPetDataByTempID(param1.getPetGrowedPetID().toString());
            this.setSkills(this.nextSkillList,_loc3_.canLearnSkills);
         }
         else
         {
            this.nextSkillList.clearAllChild(this.nextSkillList);
         }
         this.setPetQualityInfo(param1);
      }
      
      public function clearInfo() : void
      {
         this.nextSkillList.clearAllChild(this.nextSkillList);
         this.skillList.clearAllChild(this.skillList);
         this.mc.txt_lv.text = "";
         this.mc.txt_quality.text = "";
         this.mc.pro_stren.updateProgressByVal(0,100);
         this.mc.pro_agi.updateProgressByVal(0,100);
         this.mc.pro_body.updateProgressByVal(0,100);
         this.mc.pro_int.updateProgressByVal(0,100);
         this.mc.txt_stren.text = "";
         this.mc.txt_agi.text = "";
         this.mc.txt_body.text = "";
         this.mc.txt_int.text = "";
      }
      
      private function setPetQualityInfo(param1:PetData) : void
      {
         this.mc.txt_lv.text = param1.grow_up_lv.toString();
         this.mc.txt_quality.text = StringUtil.substitute(Globalization.getString("infoMc.3"),param1.quality);
         this.mc.txt_quality.textColor = ItemQualityInfo.getQualityColor(param1.quality);
         var _loc2_:Number = Number(param1.getPetMaxQualityInfoByType(PetData.Q_POW));
         this.setBarValue(this.mc.pro_stren,this.mc.txt_stren,this.mc.txt_str_add,param1.pow_cur,_loc2_);
         var _loc3_:Number = Number(param1.getPetMaxQualityInfoByType(PetData.Q_SEN));
         this.setBarValue(this.mc.pro_agi,this.mc.txt_agi,this.mc.txt_agi_add,param1.sen_cur,_loc3_);
         var _loc4_:Number = Number(param1.getPetMaxQualityInfoByType(PetData.Q_PHY));
         this.setBarValue(this.mc.pro_body,this.mc.txt_body,this.mc.txt_body_add,param1.phy_cur,_loc4_);
         var _loc5_:Number = Number(param1.getPetMaxQualityInfoByType(PetData.Q_INT));
         this.setBarValue(this.mc.pro_int,this.mc.txt_int,this.mc.txt_int_add,param1.int_cur,_loc5_);
      }
      
      private function setBarValue(param1:ProgressBar, param2:Label, param3:RichTextArea, param4:int, param5:int) : void
      {
         var _loc6_:String = "";
         param1.updateProgressByVal(param4,param5);
         param2.htmlText = StringUtil.substitute(Globalization.getString("petSys.10"),ChineseString.numFloorToString(param4,100000),ChineseString.numFloorToString(param5,100000));
         param3.richText = "";
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
   }
}

