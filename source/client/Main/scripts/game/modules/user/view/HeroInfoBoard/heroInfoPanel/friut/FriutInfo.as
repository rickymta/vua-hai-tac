package game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDevilFruit;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.event.ListEvent;
   import mx.utils.StringUtil;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class FriutInfo extends UISprite implements IToolTipAble
   {
      
      private var _isOpen:Boolean;
      
      private var _isEquip:Boolean;
      
      private var _friutData:DevilFruit;
      
      private var heroid:uint;
      
      private var position:int;
      
      private var backGround:UISkin;
      
      private var lock_bg:UISkin;
      
      private var qulityImg:UISkin;
      
      private var fruitImage:Bitmap;
      
      private var bitmapdata:BitmapData;
      
      public function FriutInfo()
      {
         super();
         this.addUI();
      }
      
      protected function addUI() : void
      {
         var _loc1_:String = null;
         this.removeMenuListener(this);
         this.removeEventListener(MouseEvent.ROLL_OVER,this.mouseHandler);
         this.removeEventListener(MouseEvent.ROLL_OUT,this.mouseHandler);
         this.removeEventListener(MouseEvent.CLICK,this.handleClickFruit);
         this.unSetToolTip();
         IconInfoMC.hide();
         if(!this.backGround)
         {
            this.backGround = UIManager.getUISkin("slot_bg");
         }
         this.addChild(this.backGround);
         if(!this._isOpen)
         {
            this.unSetToolTip();
         }
         if(this._isOpen && !this._friutData)
         {
            this.setToolTip(Globalization.getString("hero.16"));
            this.addEventListener(MouseEvent.CLICK,this.handleClickFruit);
         }
         else if(this._isOpen && Boolean(this._friutData))
         {
            this.addEventListener(MouseEvent.ROLL_OVER,this.mouseHandler);
            this.addEventListener(MouseEvent.ROLL_OUT,this.mouseHandler);
            this.addMenuListeners(this);
         }
         if(this.fruitImage == null)
         {
            this.fruitImage = new Bitmap();
            this.addChild(this.fruitImage);
         }
         if(this._friutData)
         {
            _loc1_ = this._friutData.itemSmall;
            if(Core.dataLib.chkData(UrlManager.getItemImgUrl(_loc1_)))
            {
               this.bitmapdata = Core.dataLib.getImgData(UrlManager.getItemImgUrl(this._friutData.itemSmall));
               this.fruitImage.bitmapData = this.bitmapdata;
            }
            else
            {
               Core.dataLib.load([UrlManager.getItemImgUrl(_loc1_)],this.complete_Handler);
            }
         }
         else
         {
            this.fruitImage.bitmapData = null;
         }
      }
      
      protected function handleClickFruit(param1:MouseEvent) : void
      {
         var _loc2_:DevilFruitChoosePanel = new DevilFruitChoosePanel();
         PopUpCenter.addPopUp(DevilFruitChoosePanel.NAME,_loc2_,true,true,[this.heroid,this.position]);
      }
      
      protected function removeUI() : void
      {
         this._friutData = null;
      }
      
      public function refresh(param1:DevilFruit, param2:Boolean, param3:int, param4:int) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:String = null;
         var _loc11_:String = null;
         this._friutData = param1;
         this._isOpen = param2;
         this.heroid = param3;
         this.position = param4;
         this.removeMenuListener(this);
         this.unSetToolTip();
         CustomToolTipManager.instance.remove(this);
         this.removeEventListener(MouseEvent.CLICK,this.handleClickFruit);
         this.removeEventListener(MouseEvent.CLICK,this.openDevilFruitHandler);
         this.removeEventListener(MouseEvent.ROLL_OVER,this.mouseHandler);
         this.removeEventListener(MouseEvent.ROLL_OUT,this.mouseHandler);
         if(this.lock_bg)
         {
            this.lock_bg.parent && removeChild(this.lock_bg);
            this.lock_bg.dispose();
            this.lock_bg = null;
         }
         if(this.qulityImg)
         {
            this.removeChild(this.qulityImg);
            this.qulityImg.dispose();
            this.qulityImg = null;
         }
         var _loc5_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.heroid);
         if(_loc5_)
         {
            _loc6_ = HeroDataUtil.indexHeroDevilAppleOpenNeedNum(_loc5_.htid,param4);
            _loc7_ = _loc5_.getPositionFruitInfo(param4);
            this.visible = true;
            switch(_loc7_)
            {
               case HeroDevilFruit.STATE_NONE:
                  this.visible = false;
                  return;
               case HeroDevilFruit.STATE_NOT_SHOW_NOT_OPEN:
                  this.visible = false;
                  return;
               case HeroDevilFruit.STATE_CAN_SHOW_NOT_OPEN:
                  this.unSetToolTip();
                  this.lock_bg = this.lock_bg || UIManager.getUISkin("lock");
                  this.lock_bg.x = 13;
                  this.lock_bg.y = 8;
                  this.lock_bg.parent || addChild(this.lock_bg);
                  _loc8_ = "";
                  if(_loc5_.isRole)
                  {
                     _loc8_ = StringUtil.substitute(Globalization.getString("hero.151"),_loc6_);
                  }
                  else
                  {
                     _loc8_ = Globalization.getString("hero.18") + _loc6_ + Globalization.getString("hero.19");
                  }
                  if(param4 != 0)
                  {
                     _loc9_ = HeroDataUtil.indexHeroDevilOpenNeedItem(_loc5_.htid,param4);
                     _loc10_ = MessageReceive.getItemColorName(_loc9_[0]) + _loc9_[1];
                     if(_loc5_.isRole)
                     {
                        _loc8_ = StringUtil.substitute(Globalization.getString("fruitInfo.22"),_loc6_) + "\n";
                     }
                     else
                     {
                        _loc8_ = StringUtil.substitute(Globalization.getString("fruitInfo.20"),_loc6_) + "\n";
                     }
                     _loc8_ += StringUtil.substitute(Globalization.getString("fruitInfo.21"),_loc10_);
                  }
                  this.setToolTip(_loc8_);
                  this.addEventListener(MouseEvent.CLICK,this.openDevilFruitHandler);
                  break;
               case HeroDevilFruit.STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY:
                  this.setToolTip(Globalization.getString("hero.16"));
                  this.addEventListener(MouseEvent.CLICK,this.handleClickFruit);
                  break;
               case HeroDevilFruit.STATE_CAN_SHOW_AND_OPEN_AND_HAVE_FRIUT:
                  if(this._friutData != null)
                  {
                     DisplayHelper.removeFromStage(this.qulityImg);
                     if(this.qulityImg)
                     {
                        this.qulityImg.dispose();
                     }
                     this.qulityImg = Slot.getQualityBorder(this._friutData.quality);
                     this.addChildAt(this.qulityImg,1);
                  }
                  this.addEventListener(MouseEvent.ROLL_OVER,this.mouseHandler);
                  this.addEventListener(MouseEvent.ROLL_OUT,this.mouseHandler);
                  this.addMenuListeners(this);
                  break;
               default:
                  this.visible = false;
                  return;
            }
         }
         if(this.fruitImage == null)
         {
            this.fruitImage = new Bitmap();
            this.addChild(this.fruitImage);
         }
         if(this._friutData)
         {
            _loc11_ = this._friutData.itemSmall;
            if(Core.dataLib.chkData(UrlManager.getItemImgUrl(_loc11_)))
            {
               this.bitmapdata = Core.dataLib.getImgData(UrlManager.getItemImgUrl(this._friutData.itemSmall));
               this.fruitImage.bitmapData = this.bitmapdata;
            }
            else
            {
               Core.dataLib.load([UrlManager.getItemImgUrl(_loc11_)],this.complete_Handler);
            }
         }
         else
         {
            this.fruitImage.bitmapData = null;
         }
      }
      
      private function openDevilFruitHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new BaseEvent("openDevilSlot",this.position));
      }
      
      override public function dispose() : void
      {
         Menu.hide();
         this.removeMenuListener(this);
         super.dispose();
         this.removeUI();
         CustomToolTipManager.instance.remove(this);
         this.bitmapdata = null;
         if(this.backGround)
         {
            if(this.backGround.bitmapData)
            {
               this.backGround.bitmapData.dispose();
            }
            this.backGround = null;
         }
      }
      
      public function get toolTipData() : Object
      {
         return this._friutData;
      }
      
      public function get toolTipContentClass() : Class
      {
         return FriutToolTip;
      }
      
      public function get friutData() : DevilFruit
      {
         return this._friutData;
      }
      
      private function addMenuListeners(param1:IEventDispatcher) : void
      {
         param1.addEventListener(MouseEvent.CLICK,this.showMenu);
      }
      
      private function removeMenuListener(param1:IEventDispatcher) : void
      {
         param1.removeEventListener(MouseEvent.CLICK,this.showMenu);
      }
      
      private function showMenu(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         Menu.createMenu().addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
         var _loc2_:Point = (param1.currentTarget as FriutInfo).localToGlobal(new Point(param1.localX,param1.localY));
         if((param1.currentTarget as FriutInfo)._friutData.canDeleted())
         {
            Menu.show(_loc2_.x,_loc2_.y,[{"label":Globalization.getString("hero.20")}]);
         }
      }
      
      protected function selectChange_Handler(param1:Event) : void
      {
         Menu.hide();
         PopUpCenter.addPopUp(DelFruitPanel.NAME,new DelFruitPanel(),true,true,[this._friutData,this.heroid,this.position]);
      }
      
      private function mouseHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               if(Boolean(this._friutData) && Boolean(this._friutData.template))
               {
                  IconInfoMC.setContent(this._friutData.template,this._friutData);
                  _loc2_ = parent.localToGlobal(new Point(this.x + this.width,this.y));
                  IconInfoMC.show(_loc2_,this.width);
               }
               break;
            case MouseEvent.ROLL_OUT:
               IconInfoMC.hide();
         }
      }
      
      private function complete_Handler() : void
      {
         if(Boolean(this._friutData) && Boolean(this.fruitImage))
         {
            this.bitmapdata = Core.dataLib.getImgData(UrlManager.getItemImgUrl(this._friutData.itemSmall));
            this.fruitImage.bitmapData = this.bitmapdata;
         }
      }
   }
}

