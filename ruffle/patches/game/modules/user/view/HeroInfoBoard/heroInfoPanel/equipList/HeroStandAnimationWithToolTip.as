package game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroPropertyToolTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RoleHeroTooTip;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.DisplayHelper;
   
   public class HeroStandAnimationWithToolTip extends UISprite implements IToolTipAble
   {

      private static const MAX_W:Number = 250;

      private static const MAX_H:Number = 280;

      private var _htid:uint;
      
      private var _standURL:String;
      
      private var _standName:String;
      
      private var _isGC:Boolean;
      
      private var _roleManlyURL:String;
      
      private var _roleManlyLv:int;
      
      public var standMC:MovieClip;
      
      public var roleManlyMC:MovieClip;
      
      public var roleManlyBottomMC:MovieClip;
      
      public var tooltipClass:Class;
      
      private var _isAttackBoolean:Boolean = false;
      
      private var _isRageSkillBoolean:Boolean = false;
      
      public function HeroStandAnimationWithToolTip()
      {
         super();
      }
      
      public function reset() : void
      {
         this._htid = 0;
         this.removeMC();
         DisplayHelper.removeFromStage(this.roleManlyMC);
      }
      
      public function refreshWithSWFName(param1:String, param2:uint) : void
      {
         this._htid = param2;
         if(this._standName != param1)
         {
            this.removeMC();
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
                  this.loadSource();
               }
            }
         }
         CustomToolTipManager.instance.remove(this);
         CustomToolTipManager.instance.add(this);
      }
      
      public function refresh(param1:uint, param2:Boolean = false, param3:Boolean = false) : void
      {
         this._isAttackBoolean = param2;
         this._isRageSkillBoolean = param3;
         var _loc4_:String = HeroDataUtil.getHeroModelid(param1);
         if(_loc4_ != this._standName || param2 != false || param3 != false)
         {
            this.removeMC();
            this._htid = param1;
            this._standName = _loc4_;
            if(Boolean(this._standName) && this._standName != null)
            {
               this._standURL = UrlManager.getHeroModelSWF(this._standName + ".swf");
               if(Core.dataLib.chkData(this._standURL))
               {
                  this.addStandMC();
               }
               else
               {
                  this.loadSource();
               }
            }
         }
         CustomToolTipManager.instance.remove(this);
         CustomToolTipManager.instance.add(this);
      }
      
      public function refreshRoleManlyMC(param1:int) : void
      {
         var manlyLv:int = param1;
         if(manlyLv > 0 && this._roleManlyLv == manlyLv)
         {
            return;
         }
         DisplayHelper.removeFromStage(this.roleManlyMC);
         DisplayHelper.removeFromStage(this.roleManlyBottomMC);
         this._roleManlyLv = manlyLv;
         if(manlyLv <= 0)
         {
            return;
         }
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
               if(_roleManlyLv == 0)
               {
                  return;
               }
               addRoleManlyMC();
            });
         }
      }
      
      public function getHeroStandPosition() : Point
      {
         if(this.standMC)
         {
            return this.localToGlobal(new Point(this.standMC.x + this.standMC.width / 4,this.standMC.y - this.standMC.height / 2));
         }
         return this.localToGlobal(new Point(this.x,this.y));
      }
      
      public function getHeroStandFeetPosition() : Point
      {
         if(this.standMC)
         {
            return this.localToGlobal(new Point(this.standMC.x,this.standMC.y));
         }
         return this.localToGlobal(new Point(this.x,this.y));
      }
      
      public function get toolTipData() : Object
      {
         return this._htid;
      }
      
      public function get toolTipContentClass() : Class
      {
         if(this.tooltipClass == null)
         {
            if(HeroDataUtil.isRoleHero(this._htid))
            {
               return RoleHeroTooTip;
            }
            return HeroPropertyToolTip;
         }
         return this.tooltipClass;
      }
      
      private function loadSource() : void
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
         var isStand:Boolean = !this._isAttackBoolean && !this._isRageSkillBoolean;
         var fit:Number = NaN;
         if(Core.dataLib.chkData(this._standURL))
         {
            if(this._isAttackBoolean)
            {
               _loc1_ = getDefinitionByName(HeroDataUtil.getAttackActionName(this._standName)) as Class;
            }
            else if(this._isRageSkillBoolean)
            {
               _loc1_ = getDefinitionByName(HeroDataUtil.getRageAttackActionName(this._standName)) as Class;
            }
            else
            {
               _loc1_ = getDefinitionByName(HeroDataUtil.getStandActionName(this._standName)) as Class;
            }
            this._isAttackBoolean = false;
            this._isRageSkillBoolean = false;
            this.removeMC();
            this.standMC = new _loc1_();
            this.standMC.x = 60;
            if(this.standMC.height < 260)
            {
               this.standMC.y = 200;
            }
            else
            {
               this.standMC.y = 220;
            }
            // VHT: model boss khổng lồ (A047 Moria 838x579, B026 1008x845...) dùng làm đồng đội tràn khỏi
            // khung và đè lên danh sách/nút. Thu nhỏ hình đứng cho vừa MAX_W x MAX_H, quanh gốc (chân).
            if(isStand && this.standMC.width > 0 && this.standMC.height > 0)
            {
               fit = Math.min(MAX_W / this.standMC.width,MAX_H / this.standMC.height);
               if(fit < 1)
               {
                  this.standMC.scaleX = fit;
                  this.standMC.scaleY = fit;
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
            this.roleManlyMC.mouseChildren = false;
            this.roleManlyMC.mouseEnabled = false;
            _loc3_ = getDefinitionByName(_loc1_[1]) as Class;
            this.roleManlyBottomMC = new _loc3_();
            this.roleManlyBottomMC.x = 60;
            this.roleManlyBottomMC.mouseChildren = false;
            this.roleManlyBottomMC.mouseEnabled = false;
            if(this.roleManlyMC.height < 200)
            {
               this.roleManlyMC.y = 195;
               this.roleManlyBottomMC.y = 195;
            }
            else
            {
               this.roleManlyMC.y = 205;
               this.roleManlyBottomMC.y = 205;
            }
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
      
      private function removeMC() : void
      {
         if(this.standMC)
         {
            DisplayHelper.removeFromStage(this.standMC);
            this.standMC.stop();
         }
      }
      
      override public function dispose() : void
      {
         DisplayHelper.removeFromStage(this.roleManlyMC);
         DisplayHelper.removeFromStage(this.roleManlyBottomMC);
         this._isGC = true;
         super.dispose();
         CustomToolTipManager.instance.remove(this);
      }
   }
}

