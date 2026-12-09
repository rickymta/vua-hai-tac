package mvc.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mvc.mediators.CrystalMediator;
   import mvc.module.Crystal;
   import mvc.module.CrystalButtonType;
   import mvc.module.RewardBGType;
   import mvc.proxys.CrystalProxy;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CrystalWindow extends ModulePart
   {
      
      public var exitBtn:Button;
      
      public var helpBtn:Button;
      
      public var gildequipBtn:Button;
      
      public var recastBtn:Button;
      
      public var bagBtn:Button;
      
      public var harvestBtn:Button;
      
      public var createBtn:Button;
      
      public var allYueliBtn:Button;
      
      public var allGoldBtn:Button;
      
      public var upgradeBtn:Button;
      
      public var upgradeByGoldBtn:Button;
      
      public var upgradeToMaxBtn:Button;
      
      public var formatBtn:Button;
      
      public var partnerBtn:Button;
      
      public var upgradeTxt:Label;
      
      public var upgradeByGoldTxt:Label;
      
      public var upgradeToMaxTxt:Label;
      
      public var crystalCountTxt:Label;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      private var buttonPanel:Sprite;
      
      private var rewardPanel:Sprite;
      
      private var textTips:UISkin;
      
      private var textBG:UISkin;
      
      private var surplusTxt:Label;
      
      private var surplusLogo:UISkin;
      
      private var surplusLogo2:UISkin;
      
      public var crystalLogo:MovieClip;
      
      public var crystalNameTxt:Label;
      
      public var rewardList:Array = [];
      
      private var pointList:Array = [[314,14],[186,82],[443,82],[121,164],[496,164],[65,254],[552,254],[76,273],[558,273]];
      
      private var crystal_create:MovieClip;
      
      private var crystal_levelUp:MovieClip;
      
      private var crystal_fail:MovieClip;
      
      private var bg:MovieClip;
      
      public function CrystalWindow()
      {
         var _loc5_:RewardComponent = null;
         super();
         this.isLive = false;
         this.bg = AssetManager.getMc("crystal_bg_mc");
         this.addChild(this.bg);
         var _loc1_:UISkin = UIManager.getUISkin("crtstal_logo1");
         _loc1_.x = 25;
         _loc1_.y = 20;
         this.addChild(_loc1_);
         this.exitBtn = new Button("",null,120,UIManager.getMultiUISkin("btn_return"));
         this.addChild(this.exitBtn);
         this.formatBtn = new Button("",null,120,UIManager.getMultiUISkin("btn_Format"));
         this.addChild(this.formatBtn);
         this.partnerBtn = new Button("",null,120,UIManager.getMultiUISkin("partner2"));
         this.addChild(this.partnerBtn);
         this.helpBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         this.addChild(this.helpBtn);
         this.gildequipBtn = new Button("",null,120,UIManager.getMultiUISkin("crtstal_gildequipBtn"));
         this.addChild(this.gildequipBtn);
         this.recastBtn = new Button("",null,120,UIManager.getMultiUISkin("crtstal_recast"));
         this.addChild(this.recastBtn);
         this.bagBtn = new Button("",null,120,UIManager.getMultiUISkin("bag"));
         this.addChild(this.bagBtn);
         var _loc2_:UISkin = UIManager.getUISkin("reward_crystal");
         _loc2_.x = 50;
         _loc2_.y = 175;
         this.addChild(_loc2_);
         this.crystalCountTxt = new Label("",TextFormatLib.format_0xfadd68_14px,[FilterLib.glow_0x272727]);
         this.addChild(this.crystalCountTxt);
         this.buttonPanel = new Sprite();
         this.addChild(this.buttonPanel);
         this.harvestBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button1"));
         this.createBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button5"));
         this.allYueliBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button7"));
         this.allGoldBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button6"));
         this.upgradeBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button2"));
         this.upgradeByGoldBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button3"));
         this.upgradeToMaxBtn = new Button("",TextFormatLib.format_0xFFED89_12px,100,UIManager.getMultiUISkin("crtstal_button4"));
         this.upgradeToMaxBtn.setToolTip(StringUtil.substitute(Globalization.getString("crystal.21"),XmlManager.crystalXML.crystal.@fastGold,Math.pow(int(XmlManager.crystalXML.crystal.@successPower) / 10000,int(XmlManager.crystalXML.crystal.@maxRank) - 1)));
         this.upgradeTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.buttonPanel.addChild(this.upgradeTxt);
         this.upgradeByGoldTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.buttonPanel.addChild(this.upgradeByGoldTxt);
         this.upgradeToMaxTxt = new Label(StringUtil.substitute(Globalization.getString("crystal.22"),XmlManager.crystalXML.crystal.@fastGold),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.upgradeToMaxTxt.name = XmlManager.crystalXML.crystal.@fastGold;
         this.buttonPanel.addChild(this.upgradeToMaxTxt);
         this.textBG = UIManager.getUISkin("crtstal_BG2");
         this.buttonPanel.addChild(this.textBG);
         this.rewardPanel = new Sprite();
         var _loc3_:int = int(this.pointList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new RewardComponent();
            _loc5_.x = this.pointList[_loc4_][0];
            _loc5_.y = this.pointList[_loc4_][1];
            this.rewardPanel.addChild(_loc5_);
            this.rewardList[_loc4_] = _loc5_;
            _loc5_.visible = false;
            _loc4_++;
         }
         this.addChild(this.rewardPanel);
         this.textTips = UIManager.getUISkin("crtstal_tips1");
         this.addChild(this.textTips);
         this.surplusLogo = UIManager.getUISkin("crtstal_logo2");
         this.addChild(this.surplusLogo);
         this.surplusLogo2 = UIManager.getUISkin("crtstal_tips2");
         this.addChild(this.surplusLogo2);
         this.surplusTxt = new Label("",TextFormatLib.format_0xffc000_16px,[FilterLib.glow_0x272727]);
         this.addChild(this.surplusTxt);
         this.crystalLogo = AssetManager.getMc("crystal_orange1");
         this.crystalLogo.visible = false;
         this.addChild(this.crystalLogo);
         this.crystalNameTxt = new Label("",TextFormatLib.format_0xFFED89_16px_bold,[FilterLib.glow_0x272727],false);
         this.crystalNameTxt.width = 200;
         this.crystalNameTxt.height = 25;
         this.addChild(this.crystalNameTxt);
         this.crystal_create = AssetManager.getMc("crystal_effect1_mc");
         this.crystal_create.stop();
         this.addListener(this.crystal_create);
         this.crystal_levelUp = AssetManager.getMc("crystal_effect3_mc");
         this.crystal_levelUp.stop();
         this.addListener(this.crystal_levelUp);
         this.crystal_fail = AssetManager.getMc("crystal_effect2_mc");
         this.crystal_fail.stop();
         this.addListener(this.crystal_fail);
         AppFacade.instance.registerMediator(new CrystalMediator(this));
         this.resize();
      }
      
      private function addListener(param1:MovieClip) : void
      {
         var playComplete:Function = null;
         var mc:MovieClip = param1;
         playComplete = function():void
         {
            mc.stop();
            var _loc1_:CrystalProxy = AppFacade.instance.retrieveProxy(CrystalProxy.NAME) as CrystalProxy;
            setInfo(_loc1_.getCrystal(),_loc1_.getIsUpdate());
            mc && mc.parent && mc.parent.removeChild(mc);
            mouseEnabled = true;
            mouseChildren = true;
         };
         mc.addFrameScript(mc.totalFrames - 1,playComplete);
      }
      
      public function resetButton(param1:int, param2:int = 0) : void
      {
         while(this.buttonPanel.numChildren)
         {
            this.buttonPanel.removeChild(this.buttonPanel.getChildAt(0));
         }
         var _loc3_:int = int(XmlManager.crystalXML.crystal.@successPower) / 10000;
         var _loc4_:Array = String(XmlManager.crystalXML.crystal.@goldRank).split(",");
         var _loc5_:Array = String(XmlManager.crystalXML.crystal.@experienceRank).split(",");
         this.upgradeByGoldTxt.text = StringUtil.substitute(Globalization.getString("crystal.16"),String(_loc4_[param2 - 1]).split("|")[0]);
         this.upgradeByGoldTxt.name = String(_loc4_[param2 - 1]).split("|")[0];
         this.upgradeByGoldBtn.setToolTip(StringUtil.substitute(Globalization.getString("crystal.17"),String(_loc4_[param2 - 1]).split("|")[0],_loc3_,int(XmlManager.crystalXML.crystal.@goldLosePower) / 10000));
         this.upgradeTxt.text = StringUtil.substitute(Globalization.getString("crystal.18"),String(_loc5_[param2 - 1]).split("|")[0]);
         this.upgradeTxt.name = String(_loc5_[param2 - 1]).split("|")[0];
         if(int(XmlManager.crystalXML.crystal.@experienceLosePower) / 10000 == 1)
         {
            this.upgradeBtn.setToolTip(StringUtil.substitute(Globalization.getString("crystal.19"),String(_loc5_[param2 - 1]).split("|")[0],_loc3_));
         }
         else
         {
            this.upgradeBtn.setToolTip(StringUtil.substitute(Globalization.getString("crystal.20"),String(_loc5_[param2 - 1]).split("|")[0],_loc3_,int(XmlManager.crystalXML.crystal.@experienceLosePower) / 10000));
         }
         switch(param1)
         {
            case CrystalButtonType.CANCREATE:
               this.buttonPanel.addChild(this.createBtn);
               this.createBtn.x = 145;
               this.buttonPanel.addChild(this.allYueliBtn);
               this.allYueliBtn.x = 20;
               this.allYueliBtn.y = 60;
               this.buttonPanel.addChild(this.allGoldBtn);
               this.allGoldBtn.x = 220;
               this.allGoldBtn.y = 60;
               break;
            case CrystalButtonType.CANHARVEST:
               this.buttonPanel.addChild(this.harvestBtn);
               this.harvestBtn.x = 10;
               break;
            case CrystalButtonType.CANUPGRADE:
               this.buttonPanel.addChild(this.harvestBtn);
               this.buttonPanel.addChild(this.upgradeBtn);
               this.buttonPanel.addChild(this.upgradeByGoldBtn);
               this.harvestBtn.x = 10;
               this.upgradeBtn.x = this.harvestBtn.x + 140;
               this.upgradeByGoldBtn.x = this.upgradeBtn.x + 140;
               this.buttonPanel.addChild(this.upgradeTxt);
               this.buttonPanel.addChild(this.upgradeByGoldTxt);
               this.upgradeTxt.x = this.upgradeBtn.x + 15;
               this.upgradeTxt.y = this.upgradeBtn.y + 60;
               this.upgradeByGoldTxt.x = this.upgradeByGoldBtn.x + 15;
               this.upgradeByGoldTxt.y = this.upgradeByGoldBtn.y + 60;
               this.textBG.x = this.upgradeTxt.x - 35;
               this.textBG.y = 58;
               this.textBG.width = 300;
               this.textBG.height = 23;
               this.buttonPanel.addChildAt(this.textBG,0);
               if(MainData.getInstance().userData.vip >= int(XmlManager.crystalXML.crystal.@vipLevel))
               {
                  this.buttonPanel.addChild(this.upgradeToMaxBtn);
                  this.upgradeToMaxBtn.x = this.upgradeByGoldBtn.x + 140;
                  this.upgradeToMaxTxt.x = this.upgradeToMaxBtn.x + 15;
                  this.upgradeToMaxTxt.y = this.upgradeToMaxBtn.y + 60;
                  this.buttonPanel.addChild(this.upgradeToMaxTxt);
                  this.textBG.width = 440;
               }
         }
         this.resetPanel();
      }
      
      private function resetPanel() : void
      {
         this.buttonPanel.x = (Core.stgW - this.buttonPanel.width) / 2;
         this.buttonPanel.y = Core.stgH / 2 + 120;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.showHandler && this.showHandler(param1);
      }
      
      override public function close() : void
      {
         this.closeHandler && this.closeHandler();
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(CrystalMediator.NAME);
         super.dispose();
      }
      
      public function setInfo(param1:Crystal, param2:Boolean) : void
      {
         var len:int = 0;
         var i:int = 0;
         var rList:Array = null;
         var xml:XML = null;
         var base:int = 0;
         var len2:int = 0;
         var z:int = 0;
         var textformat:TextFormat = null;
         var crystalids:int = 0;
         var reward:RewardComponent = null;
         var data:Crystal = param1;
         var isUpdate:Boolean = param2;
         var list:Array = String(XmlManager.crystalXML.crystal[0].@digTime).split("|");
         this.surplusTxt.text = data.last_crystal_times + "/" + list[MainData.getInstance().userData.vip] * int(XmlManager.crystalXML.crystal[0].@accumulateDays);
         if(data.crystal_id == 0)
         {
            this.crystalLogo.visible = false;
            this.crystalNameTxt.visible = false;
            this.resetButton(CrystalButtonType.CANCREATE,data.crystal_lv);
            len = int(this.rewardList.length);
            i = 0;
            while(i < len)
            {
               (this.rewardList[i] as RewardComponent).visible = false;
               i++;
            }
         }
         else
         {
            rList = [];
            xml = XmlManager.crystal_rewardXML.crystal_reward.(@id == data.crystal_id)[0];
            base = Math.pow(int(XmlManager.crystalXML.crystal.@successPower) / 10000,data.crystal_lv - 1);
            if(data.crystal_satus == 3)
            {
               base = base * int(XmlManager.crystalXML.crystal.@experienceLosePower) / 10000;
            }
            else if(data.crystal_satus == 2)
            {
               base = base * int(XmlManager.crystalXML.crystal.@goldLosePower) / 10000;
            }
            if(xml.@item != "")
            {
               crystalids = int(String(XmlManager.crystal_rewardXML.crystal_reward[0].@item).split("|")[0]);
               rList.push([RewardBGType.reward_crystal,ItemManager.getInstance().getItemTemplate("" + crystalids).namespace1::name + "x" + base * int(String(xml.@item).split("|")[1])]);
            }
            if(int(xml.@belly) != 0)
            {
               rList.push([RewardBGType.reward_belly,Globalization.getString("crystal.6") + this.formatNumber(base * int(xml.@belly))]);
            }
            if(int(xml.@experience) != 0)
            {
               rList.push([RewardBGType.reward_experence,Globalization.getString("crystal.7") + this.formatNumber(base * int(xml.@experience))]);
            }
            if(int(xml.@exp) != 0)
            {
               rList.push([RewardBGType.reward_exp,Globalization.getString("crystal.8") + this.formatNumber(base * int(xml.@exp) * HeroDetailData(MainData.getInstance().groupData.roleModle).level)]);
            }
            if(int(xml.@prestige) != 0)
            {
               rList.push([RewardBGType.reward_prestige,Globalization.getString("crystal.9") + this.formatNumber(base * int(xml.@prestige))]);
            }
            if(int(xml.@jewelryElement) != 0)
            {
               rList.push([RewardBGType.reward_element_stone,Globalization.getString("crystal.10") + this.formatNumber(base * int(xml.@jewelryElement))]);
            }
            if(int(xml.@jewelryEnery) != 0)
            {
               rList.push([RewardBGType.reward_energy_stone,Globalization.getString("crystal.11") + this.formatNumber(base * int(xml.@jewelryEnery))]);
            }
            if(int(xml.@starstone) != 0)
            {
               rList.push([RewardBGType.reward_star_stone,Globalization.getString("crystal.12") + this.formatNumber(base * int(xml.@starstone))]);
            }
            if(int(xml.@honour) != 0)
            {
               rList.push([RewardBGType.reward_honour,Globalization.getString("crystal.13") + this.formatNumber(base * int(xml.@honour))]);
            }
            if(int(xml.@blueSoul) != 0)
            {
               rList.push([RewardBGType.reward_blue_soul,Globalization.getString("crystal.14") + this.formatNumber(base * int(xml.@blueSoul))]);
            }
            if(int(xml.@purpleSoul) != 0)
            {
               rList.push([RewardBGType.reward_purple_soul,Globalization.getString("crystal.15") + this.formatNumber(base * int(xml.@purpleSoul))]);
            }
            len2 = int(this.rewardList.length);
            z = 0;
            while(z < len2)
            {
               reward = this.rewardList[z];
               if(rList[z] != undefined)
               {
                  reward.setData(rList[z][0],rList[z][1],isUpdate);
                  reward.visible = true;
               }
               else
               {
                  reward.visible = false;
               }
               z++;
            }
            if(data.crystal_lv == int(XmlManager.crystalXML.crystal[0].@maxRank))
            {
               this.resetButton(CrystalButtonType.CANHARVEST,data.crystal_lv);
            }
            else
            {
               this.resetButton(CrystalButtonType.CANUPGRADE,data.crystal_lv);
               if(data.crystal_satus == 0)
               {
                  this.upgradeBtn.enabled = true;
                  this.upgradeByGoldBtn.enabled = true;
                  if(data.crystal_lv != 1)
                  {
                     this.upgradeToMaxBtn.enabled = false;
                  }
                  else
                  {
                     this.upgradeToMaxBtn.enabled = true;
                  }
               }
               else
               {
                  this.upgradeBtn.enabled = false;
                  this.upgradeByGoldBtn.enabled = false;
                  this.upgradeToMaxBtn.enabled = false;
               }
            }
            if(this.crystalLogo != null)
            {
               this.crystalLogo.stop();
               this.crystalLogo.parent.removeChild(this.crystalLogo);
               this.crystalLogo = null;
            }
            this.crystalLogo = AssetManager.getMc(xml["@photoWay_" + data.crystal_lv]);
            this.crystalLogo.x = Core.stgW / 2 + 15;
            this.crystalLogo.y = Core.stgH / 2 - 30;
            this.addChild(this.crystalLogo);
            this.addChild(this.crystalNameTxt);
            if(data.crystal_satus != 2 && data.crystal_satus != 3)
            {
               this.crystalLogo.visible = true;
            }
            else
            {
               this.crystalLogo.visible = false;
            }
            this.crystalNameTxt.visible = true;
            this.crystalNameTxt.text = xml.@crystalName + "  Lv." + data.crystal_lv;
            textformat = new TextFormat("Verdana",16,16772489,null,null,null,null,null,"center");
            textformat.color = ItemQualityInfo.getQualityColor(int(xml.@crystalColour));
            this.crystalNameTxt.defaultTextFormat = textformat;
            this.crystalNameTxt.setTextFormat(textformat);
         }
      }
      
      private function formatNumber(param1:int) : String
      {
         if(param1 >= 10000)
         {
            return StringUtil.substitute(Globalization.getString("user.36"),Math.floor(param1 / 10000));
         }
         return param1 + "";
      }
      
      public function setCreateInfo(param1:Object) : void
      {
         this.crystal_create.x = Core.stgW / 2 + 5;
         this.crystal_create.y = Core.stgH / 2 + 35;
         this.playEffect(this.crystal_create);
         this.addChild(this.crystal_create);
      }
      
      public function playEffect(param1:MovieClip) : void
      {
         param1.play();
         this.mouseEnabled = false;
         this.mouseChildren = false;
      }
      
      public function setUpgrade() : void
      {
         this.crystal_levelUp.x = Core.stgW / 2 + 5;
         this.crystal_levelUp.y = Core.stgH / 2 + 35;
         this.playEffect(this.crystal_levelUp);
         this.addChild(this.crystal_levelUp);
      }
      
      public function setUpgradeFail() : void
      {
         this.crystal_fail.x = Core.stgW / 2 + 5;
         this.crystal_fail.y = Core.stgH / 2 + 35;
         this.playEffect(this.crystal_fail);
         this.addChild(this.crystal_fail);
      }
      
      public function resize() : void
      {
         this.bg.x = (Core.stgW - this.bg.width) / 2;
         this.bg.y = (Core.stgH - this.bg.height) / 2;
         this.exitBtn.x = Core.stgW - 100;
         this.exitBtn.y = 15;
         this.recastBtn.x = Core.stgW - 180;
         this.recastBtn.y = 15;
         this.gildequipBtn.x = Core.stgW - 260;
         this.gildequipBtn.y = 15;
         this.bagBtn.x = Core.stgW - 320;
         this.bagBtn.y = 10;
         this.helpBtn.x = 175;
         this.helpBtn.y = Core.stgH - 320;
         this.formatBtn.x = 42;
         this.formatBtn.y = Core.stgH - 320;
         this.partnerBtn.x = 105;
         this.partnerBtn.y = Core.stgH - 320;
         this.crystalCountTxt.x = 115;
         this.crystalCountTxt.y = 190;
         this.textTips.x = (Core.stgW - this.textTips.width) / 2;
         this.textTips.y = Core.stgH - 30;
         this.surplusLogo.x = Core.stgW - 250;
         this.surplusLogo.y = Core.stgH - 40;
         this.surplusLogo2.x = Core.stgW - 200;
         this.surplusLogo2.y = Core.stgH - 30;
         this.surplusTxt.x = Core.stgW - 90;
         this.surplusTxt.y = Core.stgH - 30;
         this.crystalLogo.x = Core.stgW / 2 + 15;
         this.crystalLogo.y = Core.stgH / 2 - 30;
         this.crystalNameTxt.x = Core.stgW / 2 - 80;
         this.crystalNameTxt.y = Core.stgH / 2 - 140;
         this.rewardPanel.x = Core.stgW / 2 - 326;
         this.rewardPanel.y = Core.stgH / 2 - 250;
         this.resetPanel();
      }
   }
}

namespace namespace1 = "game.items.framework.interfaces:IBasicInterface";
