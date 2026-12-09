package game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill
{
   import flash.display.Bitmap;
   import game.data.skill.SkillInfoADT;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   
   public class skillTooltip extends AbToolTipContainer
   {
      
      private var skillIcon:Bitmap;
      
      private var skillName:Label;
      
      private var imgURL:String;
      
      private var lineOfFirst:UISkin;
      
      private var lineOfSecond:UISkin;
      
      private var des:Label;
      
      private var skillTip:Label;
      
      private var skillADT:SkillInfoADT;
      
      public function skillTooltip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         resizeBackGroundSize(180,200);
      }
      
      override public function show(param1:Object = null) : void
      {
         this.skillADT = param1 as SkillInfoADT;
         if(this.skillADT == null || this.parent == null || this.skillADT.isNull)
         {
            return;
         }
         if(this.skillIcon == null)
         {
            this.skillIcon = new Bitmap();
            this.skillIcon.x = 121;
            this.skillIcon.y = 7;
            this.addChild(this.skillIcon);
         }
         if(this.skillName == null)
         {
            this.skillName = new Label(this.skillADT.name.substr(0,8),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
            this.skillName.x = 4;
            this.skillName.y = 7;
            this.addChild(this.skillName);
         }
         if(this.skillTip == null)
         {
            this.skillTip = new Label(this.skillADT.tip,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
            this.skillTip.x = 20;
            this.skillTip.y = 50;
            this.addChild(this.skillTip);
         }
         if(this.lineOfFirst == null)
         {
            this.lineOfFirst = this.getLine();
            this.lineOfFirst.x = 15;
            this.lineOfFirst.y = 66;
            this.addChild(this.lineOfFirst);
         }
         if(this.des == null)
         {
            this.des = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],true);
            this.des.x = 8;
            this.des.y = 77;
            this.des.multiline = true;
            this.des.wordWrap = true;
            this.des.width = 165;
            this.addChild(this.des);
         }
         if(this.skillADT != null && this.skillADT.id > 0)
         {
            if(this.skillADT.name != null)
            {
               this.skillName.text = this.skillADT.name.substr(0,8);
            }
            else
            {
               this.skillName.text = "";
            }
            if(this.skillADT.des != null)
            {
               this.des.text = this.skillADT.des;
            }
            else
            {
               this.des.text = "";
            }
            if(this.skillADT.tip != null)
            {
               this.skillTip.text = this.skillADT.tip;
            }
            else
            {
               this.skillTip.text = "";
            }
         }
         var _loc2_:int = 0;
         if(this.skillTip.width > 145)
         {
            _loc2_ = this.skillTip.width - 145;
            this.des.width = 165 + _loc2_;
            this.skillIcon.x = 121 + _loc2_;
         }
         else
         {
            this.des.width = 165;
            this.skillIcon.x = 121;
            this.skillTip.width = 145;
         }
         resizeBackGroundSize(180 + _loc2_,this.des.y + this.des.height + 10);
         this.loadHeadImg();
      }
      
      private function loadHeadImg() : void
      {
         if(this.skillIcon)
         {
            this.imgURL = this.skillADT.iconURL;
            this.skillIcon.visible = true;
            if(this.imgURL != null && this.imgURL != "")
            {
               if(Core.dataLib.chkData(this.imgURL))
               {
                  this.skillIcon.bitmapData = Core.dataLib.getImgData(this.imgURL);
               }
               else
               {
                  Core.dataLib.load([this.imgURL],this.onImgLoadComplete);
               }
            }
            else
            {
               this.skillIcon.visible = false;
            }
         }
      }
      
      private function onImgLoadComplete() : void
      {
         if(this.skillIcon != null)
         {
            this.skillIcon.bitmapData = Core.dataLib.getImgData(this.imgURL);
         }
      }
      
      private function getLine() : UISkin
      {
         var _loc1_:UISkin = UIManager.getUISkin("split_line");
         _loc1_.width = 150;
         return _loc1_;
      }
   }
}

