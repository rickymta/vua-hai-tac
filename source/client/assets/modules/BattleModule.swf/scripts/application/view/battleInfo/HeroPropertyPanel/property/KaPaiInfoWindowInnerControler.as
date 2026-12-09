package application.view.battleInfo.HeroPropertyPanel.property
{
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.Core;
   import mmo.ui.control.slot.SlotItem;
   import model.PlayerListModel;
   import model.PlayerModel;
   import util.Globalization;
   
   public class KaPaiInfoWindowInnerControler
   {
      
      private var _ui:KaPaiInfoWindow;
      
      private var _selected:ImageSelectAbleButton;
      
      private var loadSwfURL:String;
      
      private var loadTargetName:String;
      
      private const BASE:uint = 10000;
      
      private var isGc:Boolean = false;
      
      public function KaPaiInfoWindowInnerControler()
      {
         super();
      }
      
      public function dispose() : void
      {
         this.isGc = true;
         this._selected = null;
      }
      
      private function getURL(param1:uint) : String
      {
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc2_.modelid);
            return UrlManager.getHeroUrl(_loc3_);
         }
         throw new Error("::bug id : 2012-3-16 21:46:11");
      }
      
      private function refreshInfo(param1:uint) : void
      {
         var _loc3_:XML = null;
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:String = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc16_:String = null;
         var _loc17_:SlotItem = null;
         var _loc18_:SlotItem = null;
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         if(_loc2_)
         {
            _loc3_ = HeroDataUtil.getElementPropertyById(_loc2_.modelid);
            if(_loc3_)
            {
               this.ui.strValue.text = Math.floor(uint(_loc3_.@strength) / 100).toString();
               this.ui.AgiValue.text = Math.floor(uint(_loc3_.@agile) / 100).toString();
               this.ui.MagicValue.text = Math.floor(uint(_loc3_.@intelligence) / 100).toString();
               _loc5_ = int(_loc3_.@phyFDmgRatio) / this.BASE;
               _loc6_ = int(_loc3_.@killFDmgRatio) / this.BASE;
               _loc7_ = int(_loc3_.@mgcFDmgRatio) / this.BASE;
               _loc8_ = int(_loc3_.@phyFEptRatio) / this.BASE;
               _loc9_ = int(_loc3_.@killFEptRatio) / this.BASE;
               _loc10_ = int(_loc3_.@mgcFEptRatio) / this.BASE;
               _loc11_ = HeroDataUtil.getHeroAttGiftLevelString(_loc5_);
               _loc12_ = HeroDataUtil.getHeroAttGiftLevelString(_loc6_);
               _loc13_ = HeroDataUtil.getHeroAttGiftLevelString(_loc7_);
               _loc14_ = HeroDataUtil.getHeroDefGiftLevelString(_loc8_);
               _loc15_ = HeroDataUtil.getHeroDefGiftLevelString(_loc9_);
               _loc16_ = HeroDataUtil.getHeroDefGiftLevelString(_loc10_);
               this.ui.giftWugongValue.text = _loc11_;
               this.ui.giftWugongValue.value = _loc5_.toString();
               this.ui.giftBiGongValue.text = _loc12_;
               this.ui.giftBiGongValue.value = _loc6_.toString();
               this.ui.giftMoGongValue.text = _loc13_;
               this.ui.giftMoGongValue.value = _loc7_.toString();
               this.ui.giftWufangValue.text = _loc14_;
               this.ui.giftWufangValue.value = _loc8_.toString();
               this.ui.giftBiFangValue.text = _loc15_;
               this.ui.giftBiFangValue.value = _loc9_.toString();
               this.ui.giftMofangValue.text = _loc16_;
               this.ui.giftMofangValue.value = _loc10_.toString();
               this.loadTargetName = _loc3_.@cardphotoid;
               this.loadSwfURL = "swfs/card/hero/" + this.loadTargetName + ".swf";
               this.checkIcon(this.loadSwfURL);
            }
            if(_loc2_.devilFriut.getDevilFruitAt(0))
            {
               _loc17_ = new SlotItem();
               _loc17_.item = _loc2_.devilFriut.getDevilFruitAt(0);
               this.ui.devilApple1.setItem(_loc17_,false,false,false,false);
            }
            else
            {
               this.ui.devilApple1.clearInfo();
               this.ui.devilApple1.visible = false;
            }
            if(_loc2_.devilFriut.getDevilFruitAt(1))
            {
               _loc18_ = new SlotItem();
               _loc18_.item = _loc2_.devilFriut.getDevilFruitAt(1);
               this.ui.devilApple2.setItem(_loc18_,false,false,false,false);
            }
            else
            {
               this.ui.devilApple2.clearInfo();
            }
            _loc4_ = SkillAndBuffXMLManager.indexSkillName(uint(_loc2_.attackSkill));
            this.ui.nameOfHero.text = _loc2_.name;
            this.ui.simpleSkill.text = Globalization.getString("infoMc.34") + _loc4_;
            _loc4_ = SkillAndBuffXMLManager.indexSkillName(uint(_loc2_.rageSkill));
            this.ui.rageSkill.text = Globalization.getString("infoMc.35") + _loc4_;
         }
      }
      
      private function checkIcon(param1:String) : void
      {
         if(this.isGc)
         {
            return;
         }
         if(this.ui.parent)
         {
            if(Core.dataLib.chkData(this.loadSwfURL))
            {
               this.ui.icon.setData(UIManager.getUISkin(this.loadTargetName));
            }
            else
            {
               Core.dataLib.load([this.loadSwfURL],this.onLoadComplete);
            }
         }
      }
      
      private function onLoadComplete() : void
      {
         if(this.isGc)
         {
            return;
         }
         this.checkIcon(this.loadSwfURL);
      }
      
      private function onSelectCallBack(param1:ImageSelectAbleButton) : void
      {
         if(this._selected == null)
         {
            this._selected = param1;
            this.refreshInfo(this._selected.tid);
         }
         else if(this._selected != param1)
         {
            this._selected.selected = false;
            this._selected = param1;
            this._selected.selected = true;
            this.refreshInfo(this._selected.tid);
         }
         else
         {
            this._selected.selected = true;
         }
      }
      
      public function refresh(param1:Array) : void
      {
         var _loc2_:Array = param1;
         var _loc3_:int = 2;
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.length);
         }
         if(_loc3_ > 5)
         {
            _loc3_ = 5;
         }
         var _loc4_:int = 1;
         while(_loc4_ <= 5)
         {
            if(Boolean(_loc2_) && Boolean(_loc2_[_loc4_ - 1]))
            {
               (this.ui["img" + _loc4_] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this.ui["img" + _loc4_] as ImageSelectAbleButton).tid = _loc2_[_loc4_ - 1].hid;
               (this.ui["img" + _loc4_] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this.ui["img" + _loc4_] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this.ui["img" + _loc4_] as ImageSelectAbleButton).reset();
               (this.ui["img" + _loc4_] as ImageSelectAbleButton).visible = false;
            }
            _loc4_++;
         }
         this._selected = this.ui["img1"] as ImageSelectAbleButton;
         (this.ui["img1"] as ImageSelectAbleButton).selected = true;
         this.refreshInfo(this._selected.tid);
      }
      
      public function setUI(param1:KaPaiInfoWindow) : void
      {
         this._ui = param1;
      }
      
      public function get ui() : KaPaiInfoWindow
      {
         return this._ui;
      }
   }
}

