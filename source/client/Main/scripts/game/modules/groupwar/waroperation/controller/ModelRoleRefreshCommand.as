package game.modules.groupwar.waroperation.controller
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.model.vo.RoleVO;
   import game.modules.groupwar.waroperation.view.WarOperationMediator;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.TextStyle;
   
   public class ModelRoleRefreshCommand extends SimpleCommand implements ICommand
   {
      
      private var _oComp:WarOperationComp;
      
      private var _roleLayer:UISprite;
      
      public function ModelRoleRefreshCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = null;
         var _loc4_:* = 0;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:RoleVO = null;
         var _loc8_:Array = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Point = null;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Boolean = false;
         var _loc25_:Boolean = false;
         var _loc26_:Boolean = false;
         this._oComp = (facade.retrieveMediator(WarOperationMediator.NAME) as WarOperationMediator).comp;
         this._roleLayer = this._oComp.roleLayer;
         var _loc2_:Object = param1.getBody();
         if(_loc2_.roadState)
         {
            if(_loc2_.roadState != this._dataProxy.fightVO.roadState)
            {
               this._oComp.changePortals(_loc2_.roadState,this._dataProxy.fightVO.isAttack);
            }
            this._dataProxy.fightVO.roadState = _loc2_.roadState;
         }
         if(_loc2_.transfer)
         {
            this._dataProxy.fightVO.transfer = _loc2_.transfer;
         }
         if(_loc2_.winStreakNameColorTransform)
         {
            this._dataProxy.fightVO.winStreakNameColorTransform = _loc2_.winStreakNameColorTransform;
         }
         if(_loc2_.battleID)
         {
            this._dataProxy.fightVO.battleID = _loc2_.battleID;
         }
         if(_loc2_.refreshMs)
         {
            this._dataProxy.fightVO.refreshMs = _loc2_.refreshMs;
            this._dataProxy.fightVO.refreshStageFrames = this._dataProxy.fightVO.refreshMs / (1000 / Core.stg.frameRate);
         }
         if(_loc2_.roadLength)
         {
            this._dataProxy.fightVO.roadLength = _loc2_.roadLength;
         }
         if(_loc2_.speed)
         {
            this._dataProxy.fightVO.speed = _loc2_.speed;
            this._dataProxy.fightVO.refreshDis = this._dataProxy.fightVO.refreshMs * this._dataProxy.fightVO.speed;
            _loc8_ = this._dataProxy.fightVO.paths[TextStyle.CHAR_UNDERLINE + "0"];
            _loc9_ = _loc8_[0];
            _loc10_ = _loc8_[1];
            _loc11_ = Number(_loc8_[2]);
            this._dataProxy.fightVO.stageSpeed = this._dataProxy.fightVO.speed / this._dataProxy.fightVO.roadLength * _loc11_ * (1000 / Core.stg.frameRate);
            _loc17_ = _loc10_.x - _loc9_.x;
            _loc18_ = _loc10_.y - _loc9_.y;
            _loc16_ = Math.atan2(_loc18_,_loc17_);
            this._dataProxy.fightVO.isAttackVX = Math.cos(_loc16_) * this._dataProxy.fightVO.stageSpeed;
            this._dataProxy.fightVO.isAttackVY = Math.sin(_loc16_) * this._dataProxy.fightVO.stageSpeed;
            this._dataProxy.fightVO.isAttackOffsetX = this._dataProxy.fightVO.isAttackVX * this._dataProxy.fightVO.refreshStageFrames;
            this._dataProxy.fightVO.isAttackOffsetY = this._dataProxy.fightVO.isAttackVY * this._dataProxy.fightVO.refreshStageFrames;
         }
         this._stageAllRoleUpdate();
         if(Boolean(_loc2_.road) && Boolean(_loc2_.road.length))
         {
            _loc5_ = _loc2_.road;
            _loc4_ = int(_loc5_.length - 1);
            while(_loc4_ > -1)
            {
               if(_loc5_[_loc4_].type == null)
               {
                  _loc5_[_loc4_].type = 0;
               }
               _loc3_ = TextStyle.CHAR_UNDERLINE + _loc5_[_loc4_].type + TextStyle.CHAR_UNDERLINE + _loc5_[_loc4_].id;
               if(this._dataProxy.fightVO.roleAll[_loc3_])
               {
                  _loc7_ = this._dataProxy.fightVO.roleAll[_loc3_];
                  _loc14_ = _loc7_.stopX;
                  _loc15_ = _loc7_.curHp;
               }
               else
               {
                  _loc7_ = new RoleVO();
                  _loc25_ = _loc24_ = true;
               }
               this._dataProxy.fightVO.roleAll[_loc3_] = _loc7_;
               for(_loc6_ in _loc5_[_loc4_])
               {
                  _loc7_[_loc6_] = _loc5_[_loc4_][_loc6_];
               }
               if(_loc7_.roadIds == null)
               {
                  _loc7_.roadIds = [_loc7_.transferId % this._dataProxy.fightVO.roadsNum];
               }
               _loc8_ = this._dataProxy.fightVO.paths[TextStyle.CHAR_UNDERLINE + _loc7_.roadIds.join(TextStyle.CHAR_UNDERLINE)];
               _loc9_ = _loc8_[0];
               _loc10_ = _loc8_[1];
               _loc11_ = Number(_loc8_[2]);
               _loc12_ = Number(_loc8_[3]);
               _loc13_ = Number(_loc8_[4]);
               if(String(_loc15_) != TextStyle.NAN && int(_loc15_) != _loc7_.curHp)
               {
                  this._oComp.changeHP(_loc3_,_loc7_.curHp,_loc7_.maxHp);
               }
               if(_loc7_.stageStop == null || String(_loc7_.stopX) != TextStyle.NAN && _loc14_ != _loc7_.stopX)
               {
                  if(_loc7_.stopX <= 0)
                  {
                     _loc7_.stageStop = _loc9_;
                  }
                  else if(_loc7_.stopX >= this._dataProxy.fightVO.roadLength)
                  {
                     _loc7_.stageStop = _loc10_;
                  }
                  else
                  {
                     _loc7_.stageStop = this._coordinateTransformation(_loc7_.stopX,_loc11_,_loc12_,_loc13_,_loc9_);
                  }
                  if(String(_loc7_.stopX) != TextStyle.NAN && _loc14_ != _loc7_.stopX)
                  {
                     this._dataProxy.fightVO.transferWalk[_loc7_.transferId] = true;
                  }
                  _loc14_ = NaN;
               }
               if(_loc24_)
               {
                  if(_loc7_.transferId < this._dataProxy.fightVO.roadsNum)
                  {
                     _loc7_.isAttack = true;
                  }
                  _loc7_.roadID = _loc7_.roadIds[0];
                  _loc7_.nameColor = this._dataProxy.winStreakNameColor(_loc7_.winStreak);
                  if(_loc7_.isAttack)
                  {
                     _loc7_.vx = this._dataProxy.fightVO.isAttackVX;
                     _loc7_.vy = this._dataProxy.fightVO.isAttackVY;
                  }
                  else
                  {
                     _loc7_.vx = -this._dataProxy.fightVO.isAttackVX;
                     _loc7_.vy = -this._dataProxy.fightVO.isAttackVY;
                  }
                  _loc22_ = 0;
                  _loc23_ = 0;
                  if(_loc7_.roadX <= 0)
                  {
                     _loc19_ = _loc9_;
                  }
                  else if(_loc7_.roadX >= this._dataProxy.fightVO.roadLength)
                  {
                     _loc19_ = _loc10_;
                  }
                  else
                  {
                     _loc19_ = this._coordinateTransformation(_loc7_.roadX,_loc11_,_loc12_,_loc13_,_loc9_);
                     if(_loc7_.isAttack)
                     {
                        _loc20_ = this._dataProxy.fightVO.isAttackOffsetX;
                        _loc21_ = this._dataProxy.fightVO.isAttackOffsetY;
                     }
                     else
                     {
                        _loc20_ = -this._dataProxy.fightVO.isAttackOffsetX;
                        _loc21_ = -this._dataProxy.fightVO.isAttackOffsetY;
                     }
                     if(_loc7_.roadX - 0 < this._dataProxy.fightVO.refreshDis || this._dataProxy.fightVO.roadLength - _loc7_.roadX < this._dataProxy.fightVO.refreshDis)
                     {
                        _loc22_ = _loc7_.vx / 2;
                        _loc23_ = _loc7_.vy / 2;
                        _loc20_ /= 2;
                        _loc21_ /= 2;
                     }
                     _loc19_.x -= _loc20_;
                     _loc19_.y -= _loc21_;
                  }
                  _loc7_.realX = _loc19_.x;
                  _loc7_.realY = _loc19_.y;
                  _loc7_.vx = _loc22_;
                  _loc7_.vy = _loc23_;
                  if(_loc7_.isAttack)
                  {
                     _loc7_.textureName = this._dataProxy.textureNameVO.backRolePrefix + _loc7_.tid;
                  }
                  else
                  {
                     _loc7_.textureName = this._dataProxy.textureNameVO.frontRolePrefix + _loc7_.tid;
                  }
                  _loc26_ = Boolean(_loc7_.id == MainData.getInstance().userData.uid);
                  this._oComp.createRole(_loc7_.textureName,_loc19_,_loc3_,_loc7_,_loc26_);
                  if(_loc26_)
                  {
                     this._dataProxy.fightVO.outState = true;
                  }
                  _loc24_ = false;
               }
               _loc4_--;
            }
            if(_loc25_)
            {
               this._oComp.sortRole();
            }
         }
      }
      
      private function _stageAllRoleUpdate() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Point = null;
         var _loc8_:Boolean = false;
         var _loc9_:String = null;
         var _loc10_:RoleVO = null;
         for(_loc9_ in this._dataProxy.fightVO.roleAll)
         {
            _loc10_ = this._dataProxy.fightVO.roleAll[_loc9_];
            if(_loc10_.name == null)
            {
               this._oComp.removeRole(_loc9_);
            }
            else
            {
               if(_loc10_.isAttack)
               {
                  _loc10_.roadX += this._dataProxy.fightVO.refreshDis;
                  if(_loc10_.roadX > this._dataProxy.fightVO.roadLength)
                  {
                     _loc10_.roadX = this._dataProxy.fightVO.roadLength;
                  }
                  _loc10_.vx = this._dataProxy.fightVO.isAttackVX;
                  _loc10_.vy = this._dataProxy.fightVO.isAttackVY;
               }
               else
               {
                  _loc10_.roadX -= this._dataProxy.fightVO.refreshDis;
                  if(_loc10_.roadX < 0)
                  {
                     _loc10_.roadX = 0;
                  }
                  _loc10_.vx = -this._dataProxy.fightVO.isAttackVX;
                  _loc10_.vy = -this._dataProxy.fightVO.isAttackVY;
               }
               if(this._dataProxy.fightVO.correct)
               {
                  _loc1_ = this._dataProxy.fightVO.paths[TextStyle.CHAR_UNDERLINE + _loc10_.roadIds.join(TextStyle.CHAR_UNDERLINE)];
                  _loc2_ = _loc1_[0];
                  _loc3_ = _loc1_[1];
                  _loc4_ = Number(_loc1_[2]);
                  _loc5_ = Number(_loc1_[3]);
                  _loc6_ = Number(_loc1_[4]);
                  if(_loc10_.roadX <= 0)
                  {
                     _loc7_ = _loc2_;
                  }
                  else if(_loc10_.roadX >= this._dataProxy.fightVO.roadLength)
                  {
                     _loc7_ = _loc3_;
                  }
                  else
                  {
                     _loc7_ = this._coordinateTransformation(_loc10_.roadX,_loc4_,_loc5_,_loc6_,_loc2_);
                     if(_loc10_.isAttack)
                     {
                        _loc7_.x -= this._dataProxy.fightVO.isAttackOffsetX;
                        _loc7_.y -= this._dataProxy.fightVO.isAttackOffsetY;
                     }
                     else
                     {
                        _loc7_.x -= -this._dataProxy.fightVO.isAttackOffsetX;
                        _loc7_.y -= -this._dataProxy.fightVO.isAttackOffsetY;
                     }
                  }
                  _loc8_ = true;
                  if(_loc10_.isAttack)
                  {
                     if(_loc10_.realX > _loc7_.x)
                     {
                        _loc8_ = false;
                     }
                  }
                  else if(_loc10_.realX < _loc7_.x)
                  {
                     _loc8_ = false;
                  }
                  if(_loc8_)
                  {
                     _loc10_.realX = _loc7_.x;
                     _loc10_.realY = _loc7_.y;
                  }
               }
            }
         }
         this._dataProxy.fightVO.correct = false;
      }
      
      private function _coordinateTransformation(param1:Number, param2:Number, param3:Number, param4:Number, param5:Point) : Point
      {
         var _loc6_:Number = param1 / this._dataProxy.fightVO.roadLength * param2;
         var _loc7_:Number = _loc6_ * (param3 / param2);
         var _loc8_:Number = _loc6_ * (param4 / param2);
         return new Point(param5.x + _loc7_,param5.y - _loc8_);
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

