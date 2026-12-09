package game.modules.groupwar.waroperation.view.components
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.groupwar.utils.TextureName;
   import game.modules.groupwar.waroperation.controller.ModelCommonCommand;
   import game.modules.groupwar.waroperation.controller.ModelPrepPathsCommand;
   import game.modules.groupwar.waroperation.controller.ModelRoleDeleteCommand;
   import game.modules.groupwar.waroperation.controller.ModelRoleRefreshCommand;
   import game.modules.groupwar.waroperation.controller.StartupCommand;
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.model.ServiceProxy;
   import game.modules.groupwar.waroperation.model.vo.NoteVO;
   import game.modules.groupwar.waroperation.model.vo.RoleVO;
   import game.modules.groupwar.waroperation.model.vo.TextureNameVO;
   import game.modules.groupwar.waroperation.view.WarOperationMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.toolTip.ToolTip;
   import util.TextStyle;
   import util.ViewUtilities;
   
   public class WarOperationComp extends UISprite
   {
      
      public static const PORTALS_PREFIX:String = "portals_";
      
      private var _facade:AppFacade;
      
      private var _portalsA:MovieClip;
      
      private var _portalsB:MovieClip;
      
      private var _roleLayer:UISprite;
      
      private var _tip:ToolTip;
      
      private var _arrow:MovieClip;
      
      private var _cd:Label;
      
      private var _topLayer:UISprite;
      
      public function WarOperationComp(param1:TextureNameVO, param2:NoteVO = null)
      {
         super();
         var _loc3_:MovieClip = addChild(AssetManager.getMc(param1.bgAndPortals)) as MovieClip;
         this._portalsA = _loc3_.getChildByName(PORTALS_PREFIX + "0") as MovieClip;
         this._portalsB = _loc3_.getChildByName(PORTALS_PREFIX + "1") as MovieClip;
         this._initPortalsAB();
         this._roleLayer = addChild(new UISprite()) as UISprite;
         this._roleLayer.mouseChildren = false;
         this._roleLayer.mouseEnabled = false;
         this._topLayer = addChild(new UISprite()) as UISprite;
         this._topLayer.mouseChildren = false;
         this._topLayer.mouseEnabled = false;
         this._initMVC(param1,param2);
      }
      
      private function _initMVC(param1:TextureNameVO, param2:NoteVO) : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup(param1,param2);
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.GROUP_WAR_OPERATION_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_OPERATION_INIT_LANES,ModelPrepPathsCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_IS_ATTACK,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_PORTAL_STATE,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_OPERATION_ROLE_REFRESH,ModelRoleRefreshCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_OPERATION_ROLE_DELETE,ModelRoleDeleteCommand);
      }
      
      private function _startup(param1:TextureNameVO, param2:NoteVO) : void
      {
         this._facade.sendNotification(NoticeConst.GROUP_WAR_OPERATION_STARTUP,[this,param1,param2]);
         this._facade.sendNotification(NoticeConst.GROUP_WAR_OPERATION_INIT_LANES);
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.GROUP_WAR_OPERATION_STARTUP,NoticeConst.GROUP_WAR_OPERATION_INIT_LANES,NoticeConst.GROUP_WAR_IS_ATTACK,NoticeConst.GROUP_WAR_PORTAL_STATE,NoticeConst.GROUP_WAR_OPERATION_ROLE_REFRESH,NoticeConst.GROUP_WAR_OPERATION_ROLE_DELETE);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(WarOperationMediator.NAME);
         if(this._arrow)
         {
            if(this._arrow.parent)
            {
               this._arrow.parent.removeChild(this._arrow);
            }
            this._arrow.gotoAndStop(1);
            this._arrow = null;
         }
         if(this._tip)
         {
            if(this._tip.parent)
            {
               this._tip.parent.removeChild(this._tip);
            }
            this._tip = null;
         }
         dispose();
      }
      
      public function freshenTime(param1:Number, param2:Number = NaN, param3:Number = NaN, param4:Boolean = false, param5:String = "") : void
      {
         if(this._cd)
         {
            this._cd.text = TextStyle.formatTime(param1,param2,param3,param4,param5);
         }
      }
      
      public function addArrowAndCD(param1:Sprite, param2:Number, param3:Number = 0) : void
      {
         var _loc4_:UISprite = null;
         var _loc5_:UISkin = null;
         if(this._arrow == null)
         {
            this._arrow = AssetManager.getMc(TextureName.ARROW);
         }
         param1.addChild(this._arrow);
         this._arrow.x = param2;
         this._arrow.y = param3;
         this._arrow.play();
         if(this._cd == null)
         {
            _loc4_ = this._topLayer.addChild(new UISprite()) as UISprite;
            _loc5_ = _loc4_.addChild(UIManager.getUISkin(TextureName.TEXT_BG_2)) as UISkin;
            _loc5_.setSize(60,20);
            this._cd = _loc4_.addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
            this._cd.x = 0;
            this._cd.y = 0;
            this._cd.autoSize = TextFieldAutoSize.CENTER;
            this._cd.width = 60;
         }
         this._cd.text = "";
         if(param3)
         {
            this._arrow.y -= 20;
            this._cd.parent.x = this._arrow.x - 30;
            this._cd.parent.y = this._arrow.y + 6;
            this._cd.parent.visible = true;
         }
         else
         {
            this._cd.parent.visible = false;
         }
      }
      
      public function createRole(param1:String, param2:Point, param3:String, param4:RoleVO, param5:Boolean = false) : void
      {
         var _loc6_:MovieClip = this._roleLayer.addChild(AssetManager.getMc(param1)) as MovieClip;
         _loc6_.x = param2.x;
         _loc6_.y = param2.y;
         _loc6_.name = param3;
         var _loc7_:UISprite = _loc6_.addChildAt(new UISprite(),0) as UISprite;
         _loc7_.x = -25;
         _loc7_.y = -(_loc6_.height + 25);
         var _loc8_:UISprite = _loc7_.addChild(new UISprite()) as UISprite;
         _loc8_.y = 22;
         var _loc9_:UISkin = _loc8_.addChild(UIManager.getUISkin(TextureName.PRO_BG_SMALL)) as UISkin;
         _loc9_.setSize(52,6);
         var _loc10_:UISkin = _loc8_.addChild(UIManager.getUISkin(TextureName.PRO_RED_TINY)) as UISkin;
         _loc10_.x = _loc10_.y = 1;
         _loc10_.setSize(50 * (param4.curHp / param4.maxHp),4);
         var _loc11_:Label = _loc7_.addChild(new Label(param4.name,new TextFormat("Verdana",12,param4.nameColor))) as Label;
         _loc11_.x = -25;
         _loc11_.autoSize = TextFieldAutoSize.CENTER;
         _loc11_.width = 100;
         if(param5)
         {
            this.addArrowAndCD(_loc7_,25);
         }
      }
      
      public function removeRole(param1:String, param2:Boolean = false, param3:String = null, param4:String = null) : void
      {
         var hit1MC:MovieClip = null;
         var flyMC:MovieClip = null;
         var hit1Time:Number = NaN;
         var role:MovieClip = null;
         var name:String = param1;
         var isSelf:Boolean = param2;
         var hit1:String = param3;
         var fly:String = param4;
         role = this._roleLayer.getChildByName(name) as MovieClip;
         if(role)
         {
            if(Boolean(isSelf) && Boolean(this._arrow) && Boolean(this._arrow.parent))
            {
               this._arrow.parent.removeChild(this._arrow);
               this._arrow.gotoAndStop(1);
            }
            role.gotoAndStop(1);
            if(fly)
            {
               hit1MC = addChild(AssetManager.getMc(hit1)) as MovieClip;
               hit1MC.gotoAndStop(1);
               flyMC = addChild(AssetManager.getMc(fly)) as MovieClip;
               flyMC.gotoAndStop(1);
               hit1MC.x = flyMC.x = role.x;
               hit1MC.y = role.y - (role.height >> 1);
               flyMC.y = role.y;
               role.x = 0;
               role.y = 0;
               (flyMC["box"] as MovieClip).addChild(role);
               hit1Time = hit1MC.totalFrames / Core.stg.frameRate;
               TweenLite.to(hit1MC,hit1Time,{
                  "frame":hit1MC.totalFrames,
                  "onComplete":this._removeTC,
                  "onCompleteParams":[hit1MC]
               });
               TweenLite.to(flyMC,flyMC.totalFrames / Core.stg.frameRate,{
                  "delay":hit1Time >> 1,
                  "frame":flyMC.totalFrames,
                  "onStart":function():void
                  {
                     if(role.numChildren)
                     {
                        role.removeChildAt(0);
                     }
                  },
                  "onComplete":this._removeTC,
                  "onCompleteParams":[flyMC]
               });
            }
            else
            {
               this._roleLayer.removeChild(role);
            }
         }
      }
      
      private function _removeTC(param1:MovieClip) : void
      {
         param1.gotoAndStop(1);
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      public function removeAllRole() : void
      {
         var _loc1_:* = int(this._roleLayer.numChildren - 1);
         while(_loc1_ > -1)
         {
            this._roleLayer.removeChildAt(_loc1_);
            _loc1_--;
         }
      }
      
      public function roleWalk(param1:Dictionary, param2:Vector.<Boolean>) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:RoleVO = null;
         var _loc5_:Boolean = false;
         var _loc6_:String = null;
         var _loc7_:* = int(this._roleLayer.numChildren - 1);
         while(_loc7_ > -1)
         {
            _loc3_ = this._roleLayer.getChildAt(_loc7_);
            _loc6_ = _loc3_.name;
            if(param1[_loc6_])
            {
               _loc5_ = true;
               _loc4_ = param1[_loc6_];
               if(_loc4_.isAttack)
               {
                  if(_loc4_.realX > _loc4_.stageStop.x)
                  {
                     param2[_loc4_.transferId] = _loc5_ = false;
                  }
               }
               else if(_loc4_.realX < _loc4_.stageStop.x)
               {
                  param2[_loc4_.transferId] = _loc5_ = false;
               }
               if(_loc5_ && param2[_loc4_.transferId])
               {
                  _loc3_.x = _loc4_.realX = _loc4_.realX + _loc4_.vx;
                  _loc3_.y = _loc4_.realY = _loc4_.realY + _loc4_.vy;
               }
            }
            else
            {
               this._roleLayer.removeChildAt(_loc7_);
            }
            _loc7_--;
         }
      }
      
      public function sortRole() : void
      {
         var _loc1_:* = 0;
         var _loc2_:int = this._roleLayer.numChildren - 1;
         var _loc3_:Array = [];
         _loc1_ = _loc2_;
         while(_loc1_ > -1)
         {
            _loc3_[_loc1_] = this._roleLayer.getChildAt(_loc1_);
            _loc1_--;
         }
         _loc3_.sortOn("y",Array.NUMERIC);
         _loc1_ = _loc2_;
         while(_loc1_ > -1)
         {
            if(this._roleLayer.getChildAt(_loc1_) != _loc3_[_loc1_])
            {
               this._roleLayer.setChildIndex(_loc3_[_loc1_],_loc1_);
            }
            _loc1_--;
         }
      }
      
      public function changeHP(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:DisplayObject = this._roleLayer.getChildByName(param1);
         if(_loc4_)
         {
            ((((_loc4_ as Sprite).getChildAt(0) as Sprite).getChildAt(0) as Sprite).getChildAt(1) as UISkin).setSize(50 * (param2 / param3),4);
         }
      }
      
      public function changeNameColor(param1:String, param2:Object) : void
      {
         var _loc4_:Label = null;
         var _loc5_:TextFormat = null;
         var _loc3_:DisplayObject = this._roleLayer.getChildByName(param1);
         if(_loc3_)
         {
            _loc4_ = ((_loc3_ as Sprite).getChildAt(0) as Sprite).getChildAt(1) as Label;
            _loc5_ = _loc4_.getTextFormat();
            _loc5_.color = param2;
            _loc4_.setTextFormat(_loc5_);
         }
      }
      
      public function changePortals(param1:int, param2:Boolean) : void
      {
         var _loc8_:MovieClip = null;
         var _loc3_:int = 3;
         if(param1 == 2)
         {
            _loc3_ = 5;
         }
         var _loc4_:int = this._portalsA.numChildren;
         var _loc5_:Number = (_loc4_ - _loc3_) / 2;
         var _loc6_:int = Math.floor(_loc5_);
         var _loc7_:int = _loc4_ - Math.ceil(_loc5_);
         var _loc9_:* = int(_loc4_ - 1);
         while(_loc9_ > -1)
         {
            if(param2)
            {
               _loc8_ = this.portalsA.getChildAt(_loc9_) as MovieClip;
            }
            else
            {
               _loc8_ = this.portalsB.getChildAt(_loc9_) as MovieClip;
            }
            if(_loc9_ < _loc6_ || _loc9_ >= _loc7_)
            {
               _loc8_.visible = false;
               _loc8_.gotoAndStop(1);
            }
            else
            {
               _loc8_.visible = true;
               _loc8_.play();
            }
            _loc9_--;
         }
      }
      
      public function showPortalsAB(param1:Boolean) : void
      {
         this._portalsA.visible = param1;
         this._portalsB.visible = !param1;
      }
      
      private function _initPortalsAB() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:MovieClip = null;
         var _loc3_:int = this._portalsA.numChildren;
         var _loc4_:* = int(_loc3_ - 1);
         while(_loc4_ > -1)
         {
            _loc1_ = this._portalsA.getChildAt(_loc4_) as MovieClip;
            _loc2_ = this._portalsB.getChildAt(_loc4_) as MovieClip;
            ViewUtilities.convertButtonMode(_loc1_);
            ViewUtilities.convertButtonMode(_loc2_);
            _loc1_.gotoAndStop(1);
            _loc2_.gotoAndStop(1);
            _loc4_--;
         }
         this._portalsA.visible = false;
         this._portalsB.visible = false;
      }
      
      public function portalsTip(param1:String = null, param2:Sprite = null) : void
      {
         var _loc3_:Point = null;
         if(this._tip == null)
         {
            this._tip = this._topLayer.addChild(new ToolTip("")) as ToolTip;
         }
         if(param1)
         {
            this._tip.setText(param1);
            _loc3_ = param2.localToGlobal(new Point(0,0));
            _loc3_ = this.getToolTipPosition(new Point(_loc3_.x,_loc3_.y));
            this._tip.x = _loc3_.x;
            this._tip.y = _loc3_.y;
            this._tip.visible = true;
         }
         else
         {
            this._tip.visible = false;
         }
      }
      
      private function getToolTipPosition(param1:Point) : Point
      {
         param1.x > Core.stgW - this._tip.width - 3 && (param1.x = Core.stgW - this._tip.width - 3);
         param1.x < 0 && (param1.x = 0);
         param1.y > Core.stgH - this._tip.height && (param1.y = param1.y - (this.height + this._tip.height));
         return param1;
      }
      
      public function get portalsA() : MovieClip
      {
         return this._portalsA;
      }
      
      public function get portalsB() : MovieClip
      {
         return this._portalsB;
      }
      
      public function get roleLayer() : UISprite
      {
         return this._roleLayer;
      }
      
      public function get topLayer() : UISprite
      {
         return this._topLayer;
      }
   }
}

