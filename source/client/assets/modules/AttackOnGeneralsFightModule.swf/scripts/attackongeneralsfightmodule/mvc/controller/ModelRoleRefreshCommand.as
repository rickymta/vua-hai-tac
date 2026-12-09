package attackongeneralsfightmodule.mvc.controller
{
   import attackongeneralsfightmodule.mvc.model.DataProxy;
   import attackongeneralsfightmodule.mvc.model.vo.MemberVO;
   import attackongeneralsfightmodule.mvc.model.vo.NPCVO;
   import attackongeneralsfightmodule.mvc.model.vo.RoleVO;
   import attackongeneralsfightmodule.mvc.view.AttackOnGeneralsFightMediator;
   import attackongeneralsfightmodule.mvc.view.components.FightLayerComp;
   import attackongeneralsfightmodule.mvc.view.utils.GL;
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import flash.geom.Point;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.TextStyle;
   
   public class ModelRoleRefreshCommand extends SimpleCommand implements ICommand
   {
      
      private var _comp:FightLayerComp;
      
      private var _roleLayer:UISprite;
      
      private var _fightMediator:AttackOnGeneralsFightMediator;
      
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
         var _loc27_:NPCVO = null;
         var _loc28_:MemberVO = null;
         var _loc29_:int = 0;
         this._fightMediator = facade.retrieveMediator(AttackOnGeneralsFightMediator.NAME) as AttackOnGeneralsFightMediator;
         this._comp = this._fightMediator.comp.fightLayer;
         this._roleLayer = this._comp.roleLayer;
         var _loc2_:Object = param1.getBody();
         if(_loc2_.transfer)
         {
            this._dataProxy.fightVO.transfer = _loc2_.transfer;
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
         if(Boolean(_loc2_.road) && Boolean(_loc2_.road.length))
         {
            _loc5_ = _loc2_.road;
            _loc4_ = int(_loc5_.length - 1);
            while(_loc4_ > -1)
            {
               _loc3_ = TextStyle.CHAR_UNDERLINE + _loc5_[_loc4_].id;
               if(this._dataProxy.fightVO.roleAll[_loc3_])
               {
                  _loc7_ = this._dataProxy.fightVO.roleAll[_loc3_];
                  _loc14_ = _loc7_.stopX;
                  _loc15_ = _loc7_.curHp;
               }
               else
               {
                  _loc7_ = new RoleVO();
                  _loc7_.keyName = _loc3_;
                  _loc25_ = _loc24_ = true;
               }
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
                  this._comp.changeHP(_loc3_,_loc7_.curHp,_loc7_.maxHp);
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
                  _loc7_.stopA = _loc9_;
                  _loc7_.stopB = _loc10_;
                  if(String(_loc7_.speed) == TextStyle.NAN)
                  {
                     if(_loc7_.type)
                     {
                        _loc7_.speed = (this._dataProxy.fightVO.NPCs[String(_loc7_.tid)] as NPCVO).speed;
                     }
                     else
                     {
                        _loc7_.speed = this._dataProxy.fightVO.userSpeed;
                     }
                  }
                  _loc7_.refreshDis = this._dataProxy.fightVO.refreshMs * _loc7_.speed;
                  _loc7_.stageSpeed = _loc7_.speed / this._dataProxy.fightVO.roadLength * _loc11_ * (1000 / Core.stg.frameRate);
                  _loc17_ = _loc10_.x - _loc9_.x;
                  _loc18_ = _loc10_.y - _loc9_.y;
                  _loc16_ = Math.atan2(_loc18_,_loc17_);
                  _loc7_.isAttackVX = Math.cos(_loc16_) * _loc7_.stageSpeed;
                  _loc7_.isAttackVY = Math.sin(_loc16_) * _loc7_.stageSpeed;
                  _loc7_.isAttackOffsetX = _loc7_.isAttackVX * this._dataProxy.fightVO.refreshStageFrames;
                  _loc7_.isAttackOffsetY = _loc7_.isAttackVY * this._dataProxy.fightVO.refreshStageFrames;
                  if(_loc7_.transferId < this._dataProxy.fightVO.roadsNum)
                  {
                     _loc7_.isAttack = true;
                  }
                  _loc7_.roadID = _loc7_.roadIds[0];
                  if(_loc7_.isAttack)
                  {
                     _loc7_.vx = _loc7_.isAttackVX;
                     _loc7_.vy = _loc7_.isAttackVY;
                  }
                  else
                  {
                     _loc7_.vx = -_loc7_.isAttackVX;
                     _loc7_.vy = -_loc7_.isAttackVY;
                  }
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
                  }
                  _loc7_.realX = _loc19_.x;
                  _loc7_.realY = _loc19_.y;
                  if(_loc7_.type)
                  {
                     _loc27_ = this._dataProxy.fightVO.NPCs[String(_loc7_.tid)] as NPCVO;
                     _loc7_.textureName = Texture.NPC + _loc27_.model;
                     _loc7_.viewName = _loc27_.name;
                     _loc7_.nameColor = 16777215;
                     _loc7_.speak = _loc27_.speak;
                     _loc7_.tipName = _loc27_.name;
                     _loc7_.tipLevel = "Lv." + _loc27_.level;
                     _loc7_.tipNPCInfo = _loc27_.info;
                     _loc7_.tipNPCNum1 = String(_loc27_.cutblood + this._dataProxy.fightVO.currentLevel.extraCutBlood);
                     _loc7_.tipNPCNum2 = String(_loc27_.killIntegral + this._dataProxy.fightVO.currentLevel.extraintegral);
                  }
                  else
                  {
                     _loc29_ = int(this._dataProxy.fightVO.membersIndex[String(_loc7_.tid)]);
                     _loc28_ = this._dataProxy.fightVO.members[_loc29_];
                     _loc7_.textureName = Texture.USER + _loc29_;
                     _loc7_.viewName = _loc28_.name;
                     _loc7_.nameColor = _loc28_.nameColor;
                     _loc7_.speak = this._dataProxy.fightVO.currentLevel.ourspeak;
                     _loc7_.tipName = _loc28_.name;
                     _loc7_.tipLevel = "Lv." + _loc28_.level;
                     if(_loc7_.boatId == 0)
                     {
                        _loc7_.boatId = 1;
                     }
                     _loc7_.tipUserSquadName = GL.SQUAD + _loc7_.boatId;
                     _loc7_.tipUserSquadHerosName = _loc28_.squadHerosName[String(_loc7_.boatId)];
                  }
                  this._comp.createRole(_loc7_);
                  _loc24_ = false;
               }
               this._dataProxy.fightVO.roleAll[_loc3_] = _loc7_;
               _loc4_--;
            }
            if(_loc25_)
            {
               this._comp.sortRole();
            }
         }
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

