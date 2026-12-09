package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.model.vo.RoleVO;
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class FightLayerComp extends UISprite
   {
      
      public static const PORTALS_PREFIX:String = "portals_";
      
      public static const ROADS:String = "roads";
      
      public static const BTN_KILL_ALL:String = "BTNKILLALLFightLayerComp";
      
      public static const BTN_KILL_ONE:String = "BTNKILLONEFightLayerComp";
      
      private var _dragLayer:Sprite;
      
      private var _otherLayer:UISprite;
      
      private var _roleLayer:UISprite;
      
      private var _roadsAndPortals:MovieClip;
      
      private var _portalsA:MovieClip;
      
      private var _portalsB:MovieClip;
      
      private var _roads:MovieClip;
      
      private var _squadList:UISprite;
      
      private var _sayBox:UISprite;
      
      private var _sayBG:UISkin;
      
      private var _sayLabel:Label;
      
      private var _tip:TipComp;
      
      public function FightLayerComp()
      {
         super();
         this._dragLayer = addChild(new UISprite()) as UISprite;
         var _loc1_:Sprite = this._dragLayer.addChild(AssetManager.getObject(Texture.MAP) as Sprite) as Sprite;
         this._roadsAndPortals = _loc1_.getChildAt(1) as MovieClip;
         this._roadsAndPortals.visible = false;
         this._portalsA = this._roadsAndPortals.getChildByName(PORTALS_PREFIX + "0") as MovieClip;
         this._portalsB = this._roadsAndPortals.getChildByName(PORTALS_PREFIX + "1") as MovieClip;
         this._portalsA.visible = false;
         this._portalsB.visible = false;
         this._roads = this._roadsAndPortals.getChildByName(ROADS) as MovieClip;
         this._roleLayer = this._dragLayer.addChild(new UISprite()) as UISprite;
         this._otherLayer = this._dragLayer.addChild(new UISprite()) as UISprite;
         this._sayBox = new UISprite();
         this._sayBox.mouseChildren = false;
         this._sayBox.mouseEnabled = false;
         this._sayBG = this._sayBox.addChild(UIManager.getUISkin(Texture.SAY_BG)) as UISkin;
         this._sayLabel = this._sayBox.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._sayLabel.x = 10;
         this._sayLabel.y = 10;
         this._sayLabel.wordWrap = true;
         this._sayLabel.width = this._sayBG.width - 20;
      }
      
      public function layout() : void
      {
         if(this._dragLayer)
         {
            this._dragLayer.x = 0;
            this._dragLayer.y = Core.stgH - Core.baseStgH;
         }
         if(this._squadList)
         {
            this._squadList.parent.x = Core.stgW - this._squadList.parent.width + 40 >> 1;
            this._squadList.parent.y = Core.stgH - 90;
         }
      }
      
      public function shake(param1:int = 3) : void
      {
         var onFinishTween:Function;
         var repeatCount:int = param1;
         if(this._dragLayer.scaleX == 1)
         {
            onFinishTween = function():void
            {
               _dragLayer.scaleX = 1;
               _dragLayer.scaleY = 1;
               layout();
            };
            this._dragLayer.scaleX = 1.1;
            this._dragLayer.scaleY = 1.1;
            TweenMax.to(this._dragLayer,0.1,{
               "repeat":repeatCount - 1,
               "y":this._dragLayer.y - (1 + Math.random() * 5),
               "x":this._dragLayer.x - (1 + Math.random() * 5),
               "delay":0.1,
               "ease":Elastic.easeInOut,
               "onComplete":onFinishTween
            });
         }
      }
      
      public function initSquadList(param1:uint, param2:Boolean, param3:Boolean) : void
      {
         var _loc5_:SquadCardComp = null;
         var _loc8_:ImgButton = null;
         var _loc9_:ImgButton = null;
         var _loc4_:UISprite = addChild(new UISprite()) as UISprite;
         this._squadList = _loc4_.addChild(new UISprite()) as UISprite;
         var _loc6_:int = 0;
         while(_loc6_ < param1)
         {
            _loc5_ = this._squadList.addChild(new SquadCardComp(_loc6_ + 1)) as SquadCardComp;
            _loc5_.x = (_loc5_.width - 8) * _loc6_;
            _loc6_++;
         }
         this._squadList.x = 20;
         this._squadList.y = 11;
         var _loc7_:UISkin = _loc4_.addChildAt(UIManager.getUISkin(Texture.HERO_LIST_BG),0) as UISkin;
         _loc7_.setSize(this._squadList.width + 20,90);
         if(param2)
         {
            _loc8_ = _loc4_.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_KILL_ALL))) as ImgButton;
            _loc8_.name = BTN_KILL_ALL;
            _loc8_.x = _loc7_.width + 15;
            _loc8_.y = _loc7_.height - _loc8_.height >> 1;
         }
         if(param3)
         {
            _loc9_ = _loc4_.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_KILL_ONE))) as ImgButton;
            _loc9_.name = BTN_KILL_ONE;
            if(_loc8_)
            {
               _loc9_.x = _loc8_.x + _loc8_.width + 15;
            }
            else
            {
               _loc9_.x = _loc7_.width + 15;
            }
            _loc9_.y = _loc7_.height - _loc9_.height >> 1;
         }
         _loc4_.x = Core.stgW - _loc4_.width + 40 >> 1;
         _loc4_.y = Core.stgH - 90;
      }
      
      public function updateSquadList(param1:Vector.<String>, param2:Boolean) : void
      {
         var _loc3_:SquadCardComp = null;
         var _loc4_:* = int(this._squadList.numChildren - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = this._squadList.getChildAt(_loc4_) as SquadCardComp;
            if(param2)
            {
               _loc3_.cd = false;
            }
            if(param1[_loc4_])
            {
               _loc3_.updateData(param1[_loc4_]);
            }
            else
            {
               _loc3_.reset();
            }
            _loc4_--;
         }
      }
      
      public function squadListCD(param1:Number) : void
      {
         var _loc2_:SquadCardComp = null;
         var _loc3_:* = int(this._squadList.numChildren - 1);
         while(_loc3_ > -1)
         {
            _loc2_ = this._squadList.getChildAt(_loc3_) as SquadCardComp;
            if(_loc2_.buttonMode)
            {
               _loc2_.cdPlay(param1);
            }
            _loc3_--;
         }
      }
      
      public function createRole(param1:RoleVO) : void
      {
         var _loc2_:MovieClip = this._roleLayer.addChild(AssetManager.getMc(param1.textureName)) as MovieClip;
         _loc2_.x = param1.realX;
         _loc2_.y = param1.realY;
         _loc2_.mouseChildren = false;
         _loc2_.name = param1.keyName;
         var _loc3_:UISprite = _loc2_.addChildAt(new UISprite(),0) as UISprite;
         _loc3_.mouseChildren = false;
         _loc3_.mouseEnabled = false;
         var _loc4_:UISprite = _loc3_.addChild(new UISprite()) as UISprite;
         _loc4_.y = 22;
         var _loc5_:UISkin = _loc4_.addChild(UIManager.getUISkin(Texture.PRO_BG_SMALL)) as UISkin;
         _loc5_.setSize(52,6);
         var _loc6_:UISkin = _loc4_.addChild(UIManager.getUISkin(Texture.PRO_RED_TINY)) as UISkin;
         _loc6_.x = _loc6_.y = 1;
         _loc6_.setSize(50 * (param1.curHp / param1.maxHp),4);
         var _loc7_:Label = _loc3_.addChild(new Label(param1.viewName,new TextFormat("Verdana",12,param1.nameColor))) as Label;
         _loc7_.x = -25;
         _loc7_.autoSize = TextFieldAutoSize.CENTER;
         _loc7_.width = 100;
         _loc7_.height = 16;
         _loc3_.x = -(_loc3_.width >> 1);
         _loc3_.y = -(_loc2_.height + 8);
      }
      
      public function removeRole(param1:RoleVO, param2:String = null) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:MovieClip = null;
         _loc4_ = this._roleLayer.getChildByName(param1.keyName) as MovieClip;
         if(_loc4_)
         {
            _loc4_.gotoAndStop(1);
            if(param2)
            {
               _loc3_ = addChild(AssetManager.getMc(param2)) as MovieClip;
               _loc3_.gotoAndStop(1);
               _loc3_.x = _loc4_.x;
               _loc3_.y = _loc4_.y - (_loc4_.height >> 1);
               TweenLite.to(_loc3_,_loc3_.totalFrames / Core.stg.frameRate,{
                  "frame":_loc3_.totalFrames,
                  "onComplete":this._removeTC,
                  "onCompleteParams":[_loc3_]
               });
            }
            this._roleLayer.removeChild(_loc4_);
         }
      }
      
      private function _removeTC(param1:MovieClip) : void
      {
         if(param1)
         {
            param1.gotoAndStop(1);
            if(param1.parent)
            {
               param1.parent.removeChild(param1);
            }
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
                  if(_loc4_.realX > _loc4_.stageStop.x + _loc4_.isAttackOffsetX)
                  {
                     if(_loc4_.realX < _loc4_.stopB.x)
                     {
                        param2[_loc4_.transferId] = false;
                     }
                     _loc5_ = false;
                  }
               }
               else if(_loc4_.realX < _loc4_.stageStop.x - _loc4_.isAttackOffsetX)
               {
                  if(_loc4_.realX > _loc4_.stopA.x)
                  {
                     param2[_loc4_.transferId] = false;
                  }
                  _loc5_ = false;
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
      
      public function sayUpdate(param1:String = null, param2:MovieClip = null) : void
      {
         if(param1)
         {
            this._sayLabel.text = param1;
            this._sayLabel.height = this._sayLabel.textHeight;
            this._sayBG.height = this._sayLabel.y + this._sayLabel.textHeight + 30;
            this._sayBox.x = -(this._sayBG.width >> 1);
            this._sayBox.y = -(param2.height + this._sayBG.height);
            param2.addChild(this._sayBox);
         }
         else if(this._sayBox.parent)
         {
            this._sayBox.parent.removeChild(this._sayBox);
         }
      }
      
      public function updateTip(param1:String = null, param2:String = null, param3:String = null, param4:String = null, param5:String = null, param6:String = null, param7:String = null, param8:Number = 0, param9:Number = 0) : void
      {
         if(this._tip)
         {
            if(this._tip.parent)
            {
               this._tip.parent.removeChild(this._tip);
            }
            this._tip.dispose();
            this._tip = null;
         }
         if(param1)
         {
            this._tip = this._dragLayer.addChild(new TipComp(param1,param2,param3,param4,param5,param6,param7)) as TipComp;
            this._tip.x = param8;
            this._tip.y = param9 - this._tip.height - (this._tip.height >> 1);
         }
      }
      
      public function kill() : void
      {
         this.updateTip();
         if(this._sayBox)
         {
            if(this._sayBox.parent)
            {
               this._sayBox.parent.removeChild(this._sayBox);
            }
            this._sayBox.dispose();
            this._sayBox = null;
         }
         dispose();
      }
      
      public function get portalsA() : MovieClip
      {
         return this._portalsA;
      }
      
      public function get portalsB() : MovieClip
      {
         return this._portalsB;
      }
      
      public function get roads() : MovieClip
      {
         return this._roads;
      }
      
      public function get roadsAndPortals() : MovieClip
      {
         return this._roadsAndPortals;
      }
      
      public function get roleLayer() : UISprite
      {
         return this._roleLayer;
      }
      
      public function get otherLayer() : UISprite
      {
         return this._otherLayer;
      }
      
      public function get dragLayer() : Sprite
      {
         return this._dragLayer;
      }
      
      public function get squadList() : UISprite
      {
         return this._squadList;
      }
      
      public function get sayBox() : UISprite
      {
         return this._sayBox;
      }
   }
}

