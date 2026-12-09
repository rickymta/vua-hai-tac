package copy.view
{
   import copy.view.mc.BossInfoMC;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillInfoADT;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BossInfoPane extends PopUpWindow
   {
      
      public static const NAME:String = "bossInfoPane";
      
      private var infoMC:BossInfoMC;
      
      private var skills:Array;
      
      private var currentPage:int;
      
      public function BossInfoPane()
      {
         super(516,378);
         title = Globalization.getString("copy.77");
         isLive = true;
         pane.y -= 8;
         pane.x = 10;
         this.infoMC = new BossInfoMC();
         pane.addChild(this.infoMC);
         this.infoMC.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SkillInfoADT = null;
         this.currentPage = param1.currentPage;
         var _loc2_:uint = 0;
         while(_loc2_ < 2)
         {
            _loc3_ = (this.currentPage - 1) * 2 + _loc2_;
            if(Boolean(this.skills) && Boolean(this.skills[_loc3_]))
            {
               _loc4_ = this.skills[_loc3_];
               if(_loc4_.id != 0)
               {
                  this.infoMC["skill" + (_loc2_ + 1)].visible = true;
                  this.infoMC["skill" + (_loc2_ + 1)].txt_name.text = _loc4_.name;
                  this.infoMC["skill" + (_loc2_ + 1)].txt_desc.text = _loc4_.des;
                  this.infoMC["skill" + (_loc2_ + 1)].icon.setData(_loc4_.rangeIMGURL);
               }
            }
            else
            {
               this.infoMC["skill" + (_loc2_ + 1)].visible = false;
            }
            _loc2_++;
         }
      }
      
      private function showGiftEffect(param1:Sprite, param2:String) : void
      {
         var _loc3_:DisplayObject = null;
         if(param2.indexOf("SSSS") != -1)
         {
            _loc3_ = AssetManager.getMc(param2);
            _loc3_.x = 17;
            _loc3_.y = 7;
         }
         else
         {
            _loc3_ = UIManager.getUISkin(param2);
         }
         if(_loc3_)
         {
            param1.addChild(_loc3_);
         }
      }
      
      public function setData(param1:int, param2:String, param3:int, param4:String, param5:Array, param6:Array, param7:OtherHeroGiftInfoADT) : void
      {
         var _loc10_:SlotTemplete = null;
         this.infoMC.txt_name.text = "Lv." + param3 + " " + param2;
         this.infoMC.txt_name.textColor = HeroDataUtil.indexHeroNameColor(param1);
         this.infoMC.txt_bossFeature.text = param4;
         this.infoMC.img.refresh(param1);
         this.infoMC.img.standMC && this.infoMC.img.standMC.play();
         this.infoMC.slot1.clearInfo();
         this.infoMC.slot2.clearInfo();
         this.infoMC.slot3.clearInfo();
         var _loc8_:int = param6.length + 1;
         var _loc9_:int = 1;
         while(_loc9_ < _loc8_)
         {
            if(param6[_loc9_ - 1])
            {
               _loc10_ = new SlotTemplete();
               _loc10_.tempID = param6[_loc9_ - 1];
               this.infoMC["slot" + _loc9_].setItem(_loc10_,false,false,false,false);
            }
            _loc9_++;
         }
         this.skills = param5;
         if(param5.length > 2)
         {
            this.infoMC.pageNavigator.visible = true;
         }
         else
         {
            this.infoMC.pageNavigator.visible = false;
         }
         this.removeUI();
         this.showGiftEffect(this.infoMC.phyattack_mc,param7.stringOfAtt);
         this.infoMC.phyattack_mc.setToolTip(param7.valueOfAtt.toString());
         this.showGiftEffect(this.infoMC.phydefend_mc,param7.stringOfAttDef);
         this.infoMC.phydefend_mc.setToolTip(param7.valueOfAttDef.toString());
         this.showGiftEffect(this.infoMC.killattack_mc,param7.stringOfKill);
         this.infoMC.killattack_mc.setToolTip(param7.valueOfKill.toString());
         this.showGiftEffect(this.infoMC.killdefend_mc,param7.stringOfKillDef);
         this.infoMC.killdefend_mc.setToolTip(param7.valueOfKillDef.toString());
         this.showGiftEffect(this.infoMC.magicattack_mc,param7.stringOfMgi);
         this.infoMC.magicattack_mc.setToolTip(param7.valueOfMgi.toString());
         this.showGiftEffect(this.infoMC.magicdefend_mc,param7.stringOfMgiDef);
         this.infoMC.magicdefend_mc.setToolTip(param7.valueOfMgiDef.toString());
         this.infoMC.pageNavigator.dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
         this.infoMC.pageNavigator.init(1,Math.ceil(param5.length / 2));
      }
      
      override public function close() : void
      {
         this.infoMC.img.standMC && this.infoMC.img.standMC.stop();
         super.close();
      }
      
      public function removeUI() : void
      {
         this.infoMC.phyattack_mc.numChildren && this.infoMC.phyattack_mc.removeChildAt(0);
         this.infoMC.phydefend_mc.numChildren && this.infoMC.phydefend_mc.removeChildAt(0);
         this.infoMC.killattack_mc.numChildren && this.infoMC.killattack_mc.removeChildAt(0);
         this.infoMC.killdefend_mc.numChildren && this.infoMC.killdefend_mc.removeChildAt(0);
         this.infoMC.magicattack_mc.numChildren && this.infoMC.magicattack_mc.removeChildAt(0);
         this.infoMC.magicdefend_mc.numChildren && this.infoMC.magicdefend_mc.removeChildAt(0);
      }
   }
}

