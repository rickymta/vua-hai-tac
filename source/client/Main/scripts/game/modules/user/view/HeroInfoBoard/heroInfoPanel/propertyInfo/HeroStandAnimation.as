package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.DisplayHelper;
   
   public class HeroStandAnimation extends UISprite implements IToolTipAble
   {
      
      public var standMC:MovieClip;
      
      public var MaxHeigh:int = 230;
      
      public var MaxWidth:int = 165;
      
      public var showTip:Boolean = false;
      
      public var isZoom:int = 0;
      
      public var roleManlyMC:MovieClip;
      
      public var roleManlyBottomMC:MovieClip;
      
      private var _htid:uint;
      
      private var _standURL:String;
      
      private var _standName:String;
      
      private var _roleManlyURL:String;
      
      private var _roleManlyLv:int;
      
      private var _isGC:Boolean;
      
      public function HeroStandAnimation()
      {
         super();
         if(this.showTip)
         {
            CustomToolTipManager.instance.add(this);
         }
      }
      
      public function refreshWithSWFName(param1:String) : void
      {
         if(this._standName != param1)
         {
            this.removeStandMC();
            this._standName = param1;
            if(Boolean(this._standName) && this._standName != null)
            {
               this._standURL = UrlManager.getHeroModelSWF(this._standName + ".swf");
               if(Core.dataLib.chkData(this._standURL))
               {
                  this.addStandMC();
               }
               else
               {
                  this.loadStandSource();
               }
            }
         }
         if(this.showTip)
         {
            CustomToolTipManager.instance.add(this);
         }
         else
         {
            CustomToolTipManager.instance.remove(this);
         }
      }
      
      public function refresh(param1:uint, param2:int = 0) : void
      {
         this.isZoom = param2;
         if(this._htid != param1)
         {
            this.removeStandMC();
            this._htid = param1;
            this._standName = HeroDataUtil.getHeroModelid(this._htid);
            if(Boolean(this._standName) && this._standName != null)
            {
               this._standURL = UrlManager.getHeroModelSWF(this._standName + ".swf");
               if(Core.dataLib.chkData(this._standURL))
               {
                  this.addStandMC();
               }
               else
               {
                  this.loadStandSource();
               }
            }
         }
         if(this.showTip)
         {
            CustomToolTipManager.instance.add(this);
         }
         else
         {
            CustomToolTipManager.instance.remove(this);
         }
      }
      
      public function refreshRoleManlyMC(param1:int) : void
      {
         var manlyLv:int = param1;
         DisplayHelper.removeFromStage(this.roleManlyMC);
         DisplayHelper.removeFromStage(this.roleManlyBottomMC);
         this._roleManlyLv = manlyLv;
         this._roleManlyURL = UrlManager.getHeroModelSWF("roleManlyEffect" + manlyLv + ".swf");
         if(Core.dataLib.chkData(this._roleManlyURL))
         {
            this.addRoleManlyMC();
         }
         else
         {
            Core.dataLib.load([this._roleManlyURL],function():void
            {
               if(_isGC)
               {
                  return;
               }
               addRoleManlyMC();
            });
         }
      }
      
      public function get toolTipData() : Object
      {
         return this._htid;
      }
      
      public function get toolTipContentClass() : Class
      {
         if(HeroDataUtil.isRoleHero(this._htid))
         {
            return RoleHeroTooTip;
         }
         return HeroPropertyToolTip;
      }
      
      private function loadStandSource() : void
      {
         Core.dataLib.load([this._standURL],this.onLoadComplete);
      }
      
      private function onLoadComplete() : void
      {
         if(this._isGC)
         {
            return;
         }
         this.addStandMC();
      }
      
      private function addStandMC() : void
      {
         var _loc1_:Class = null;
         var _loc2_:Number = NaN;
         if(Core.dataLib.chkData(this._standURL))
         {
            _loc1_ = getDefinitionByName(HeroDataUtil.getStandActionName(this._standName)) as Class;
            this.standMC = new _loc1_();
            this.standMC.x = 60;
            if(this.standMC.height < 200)
            {
               this.standMC.y = 200;
            }
            else
            {
               this.standMC.y = 220;
            }
            _loc2_ = 1;
            if(this.isZoom == 0)
            {
               if(this._htid == 2107101)
               {
                  _loc2_ = 0.7;
                  this.standMC.scaleX = _loc2_;
                  this.standMC.scaleY = _loc2_;
               }
               else if(this.standMC.width > this.MaxWidth)
               {
                  _loc2_ = this.MaxWidth / this.standMC.width;
                  this.standMC.scaleX = _loc2_;
                  this.standMC.scaleY = _loc2_;
               }
               if(this.standMC.height > this.MaxHeigh)
               {
                  _loc2_ = this.MaxHeigh / this.standMC.height;
                  this.standMC.scaleX = _loc2_;
                  this.standMC.scaleY = _loc2_;
               }
            }
            if(Boolean(this.roleManlyMC) && Boolean(this.roleManlyMC.parent))
            {
               this.addChildAt(this.standMC,1);
               this.addChildAt(this.roleManlyMC,2);
            }
            else
            {
               this.addChild(this.standMC);
            }
         }
      }
      
      private function addRoleManlyMC() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Class = null;
         var _loc3_:Class = null;
         if(Core.dataLib.chkData(this._roleManlyURL))
         {
            _loc1_ = HeroDataUtil.getRoleManlyEffectArr(this._roleManlyLv);
            _loc2_ = getDefinitionByName(_loc1_[0]) as Class;
            this.roleManlyMC = new _loc2_();
            this.roleManlyMC.x = 60;
            _loc3_ = getDefinitionByName(_loc1_[1]) as Class;
            this.roleManlyBottomMC = new _loc3_();
            this.roleManlyBottomMC.x = 60;
            this.roleManlyMC.y = 200;
            this.roleManlyBottomMC.y = 200;
            this.addChildAt(this.roleManlyBottomMC,0);
            if(Boolean(this.standMC) && Boolean(this.standMC.parent))
            {
               this.addChildAt(this.standMC,1);
               this.addChildAt(this.roleManlyMC,2);
            }
            else
            {
               this.addChild(this.roleManlyMC);
            }
         }
      }
      
      private function removeStandMC() : void
      {
         DisplayHelper.removeFromStage(this.standMC);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeStandMC();
         DisplayHelper.removeFromStage(this.roleManlyMC);
         DisplayHelper.removeFromStage(this.roleManlyBottomMC);
         this._isGC = true;
         CustomToolTipManager.instance.remove(this);
      }
   }
}

