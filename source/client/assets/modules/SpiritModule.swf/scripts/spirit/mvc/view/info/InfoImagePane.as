package spirit.mvc.view.info
{
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritNatureSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.town.view.SpiritAvatar;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mx.utils.StringUtil;
   import spirit.mvc.mc.SkillSlot;
   import util.ChineseString;
   import util.Globalization;
   
   public class InfoImagePane extends UISprite
   {
      
      public var avatar:SpiritAvatar;
      
      public var text_level:Label;
      
      public var text_name:Label;
      
      public var btn_talent:SkillSlot;
      
      public var bar_exp:ProgressBar;
      
      public var txt_exp:Label;
      
      public var btn_take:Button;
      
      public var text_owner:Label;
      
      public function InfoImagePane()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("spiritRole_bg");
         _loc1_.setSize(176,236);
         _loc1_.x = 0;
         _loc1_.y = 0;
         addChild(_loc1_);
         this.avatar = new SpiritAvatar();
         this.avatar.x = 72;
         this.avatar.y = 204;
         addChild(this.avatar);
         this.text_level = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.text_level.x = 40;
         this.text_level.y = 16;
         addChild(this.text_level);
         this.text_name = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.text_name.x = 84;
         this.text_name.y = 15;
         addChild(this.text_name);
         this.btn_talent = new SkillSlot();
         this.btn_talent.x = 130;
         this.btn_talent.y = 40;
         addChild(this.btn_talent);
         this.bar_exp = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar_exp.width = 132;
         this.bar_exp.x = 22;
         this.bar_exp.y = 166;
         addChild(this.bar_exp);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 19;
         _loc1_.y = 163;
         addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 22;
         this.txt_exp.y = 161;
         this.txt_exp.width = 132;
         addChild(this.txt_exp);
         this.btn_take = new Button(Globalization.getString("spirit.23"),TextFormatLib.format_0xFFB932_12px,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_take.setTextOffset(0,-2);
         this.btn_take.x = 65;
         this.btn_take.y = 181;
         addChild(this.btn_take);
         this.text_owner = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.text_owner.autoSize = TextFieldAutoSize.CENTER;
         this.text_owner.x = 22;
         this.text_owner.y = 207;
         this.text_owner.width = 132;
         addChild(this.text_owner);
      }
      
      public function setData(param1:SpiritData) : void
      {
         this.setIcon(param1);
         this.text_level.text = "Lv." + param1.level;
         this.text_name.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + param1.name + "</font>";
         this.setTalent(param1);
         this.setExp(param1);
         this.setOwner(param1);
      }
      
      private function setIcon(param1:SpiritData) : void
      {
         while(this.avatar.numChildren > 0)
         {
            this.avatar.removeChildAt(0);
         }
         if(param1.petUIoffset.length == 2)
         {
            if(int(param1.petUIoffset[0]) > 10000)
            {
               this.avatar.x -= int(param1.petUIoffset[0]) - 10000;
            }
            else
            {
               this.avatar.x += int(param1.petUIoffset[0]);
            }
            if(int(param1.petUIoffset[1]) > 10000)
            {
               this.avatar.y -= int(param1.petUIoffset[1]) - 10000;
            }
            else
            {
               this.avatar.y += int(param1.petUIoffset[1]);
            }
         }
         this.avatar.init(int(param1.action_tempID));
      }
      
      private function setTalent(param1:SpiritData) : void
      {
         var _loc2_:SpiritNatureSkillData = new SpiritNatureSkillData({
            "id":param1.natural_skills_id,
            "lv":1
         });
         this.btn_talent.setData(_loc2_);
      }
      
      private function setExp(param1:SpiritData) : void
      {
         var _loc2_:int = int(param1.expUpgradeID);
         var _loc3_:int = int(UpgradeManager.instance.getNeedExpBylevel(_loc2_,param1.level + 1));
         try
         {
            this.bar_exp.updateProgressByVal(param1.exp,_loc3_);
         }
         catch(e:Error)
         {
         }
         this.txt_exp.text = "EXP " + this.localValue(param1.exp) + "/" + this.localValue(_loc3_);
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      private function setOwner(param1:SpiritData) : void
      {
         var _loc3_:HeroDetailData = null;
         this.text_owner.text = "";
         if(!param1.isEquip)
         {
            return;
         }
         var _loc2_:String = param1.whoEquiped;
         if(_loc2_.length < 1)
         {
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(param1.owner);
            _loc2_ = _loc3_.name;
         }
         if(_loc2_.length)
         {
            this.text_owner.text = StringUtil.substitute(Globalization.getString("spirit.24"),_loc2_);
         }
      }
   }
}

