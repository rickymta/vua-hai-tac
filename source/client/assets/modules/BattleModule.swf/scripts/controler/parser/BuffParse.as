package controler.parser
{
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.BuffADT;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseActionForBuffModify;
   import controler.animation.baseAction.BaseActionForModifyPlayer;
   import controler.animation.baseAction.BaseActionForPlayAnimationRelateToRolePotion;
   import controler.animation.baseAction.BaseActionForPlayerUnderAttack;
   import controler.animation.baseAction.BaseActionForRageChange;
   import controler.animation.baseAction.BaseActionForShowActionType;
   import controler.animation.baseAction.BaseActionForShowHpChangeAnimation;
   import controler.animation.baseAction.BaseActionForShowHurtValue;
   import controler.animation.baseAction.BaseActionForShowMulityAttackTotalDamageAnimation;
   import controler.animation.baseAction.BaseActionForShowStand;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.RunInOneTime;
   import controler.animation.control.RunInOneTimeForIgnoreableActions;
   import controler.animation.control.RunOneByOneIndeed;
   import controler.animation.control.RunOneByOneStrick;
   import display.PlayerRole;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BuffParse
   {
      
      public function BuffParse()
      {
         super();
      }
      
      public static function getBuffDamageAnimation(param1:uint, param2:uint) : BaseActionForPlayAnimationRelateToRolePotion
      {
         var _loc3_:String = SkillAndBuffXMLManager.indexBuffDamageClassName(param2);
         var _loc4_:uint = uint(SkillAndBuffXMLManager.indexBuffDamagePostion(param2));
         return new BaseActionForPlayAnimationRelateToRolePotion(param1,_loc3_,_loc4_);
      }
      
      public static function getBuffCommand(param1:BuffADT, param2:uint, param3:PlayerRole, param4:uint, param5:int, param6:Point, param7:Boolean = false) : RunOneByOneIndeed
      {
         var _loc9_:uint = 0;
         var _loc10_:uint = 0;
         var _loc11_:String = null;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc14_:RunOneByOneStrick = null;
         var _loc15_:BaseActionForRageChange = null;
         var _loc16_:BaseActionForShowHurtValue = null;
         var _loc17_:BaseActionForShowHurtValue = null;
         var _loc18_:BaseActionForShowHpChangeAnimation = null;
         var _loc19_:RunOneByOneStrick = null;
         var _loc20_:BaseActionForShowStand = null;
         var _loc21_:BaseActionForPlayerUnderAttack = null;
         var _loc22_:RunOneByOneIndeed = null;
         var _loc23_:uint = 0;
         var _loc24_:BaseActionForPlayAnimationRelateToRolePotion = null;
         var _loc25_:RunOneByOneIndeed = null;
         var _loc26_:BaseActionForModifyPlayer = null;
         var _loc27_:BaseActionForModifyPlayer = null;
         var _loc28_:BaseActionForModifyPlayer = null;
         var _loc29_:uint = 0;
         var _loc30_:Point = null;
         var _loc31_:BaseActionForPlayAnimationRelateToRolePotion = null;
         var _loc32_:uint = 0;
         var _loc33_:BaseActionForShowActionType = null;
         var _loc34_:Point = null;
         var _loc35_:BaseActionForPlayAnimationRelateToRolePotion = null;
         var _loc36_:uint = 0;
         var _loc8_:RunOneByOneIndeed = new RunOneByOneIndeed();
         param6 = new Point();
         !param6 && (param6);
         param6.x = param3.currentPosition.x;
         param6.y = param3.currentPosition.y;
         if(Boolean(param1.buffDamageList) && param1.buffDamageList.length > 0)
         {
            _loc9_ = param1.buffDamageList.length;
            _loc13_ = 0;
            while(_loc13_ < _loc9_)
            {
               _loc10_ = param1.buffDamageList[_loc13_].id;
               _loc14_ = new RunOneByOneStrick();
               _loc23_ = uint(SkillAndBuffXMLManager.indexBuffDamageTime(_loc10_));
               if(_loc23_ == param2)
               {
                  _loc19_ = new RunOneByOneStrick();
                  _loc19_.autoDispose = true;
                  _loc24_ = BuffParse.getBuffDamageAnimation(param3.uid,_loc10_);
                  _loc24_.upTarget = true;
                  _loc24_.deepStart = param4;
                  _loc24_.yIndex = param5;
                  _loc19_.pushOneCommand(_loc24_);
                  if(param1.buffDamageList[_loc13_].isRageChange)
                  {
                     _loc15_ = new BaseActionForRageChange();
                     _loc15_.buff = param1.buffDamageList[_loc13_].id;
                     _loc15_.isBuff = true;
                     _loc15_.pushRageData(param3.uid,param1.buffDamageList[_loc13_].damage);
                  }
                  else if((param1.buffDamageList[_loc13_].isHpChange || param1.buffDamageList[_loc13_].isMaxHpChange) && param1.buffDamageList[_loc13_].damage != 0)
                  {
                     if(param1.buffDamageList[_loc13_].isMaxHpChange)
                     {
                        _loc16_ = new BaseActionForShowHurtValue(param3.uid,-param1.buffDamageList[_loc13_].damage,null,param6,1,false);
                        _loc19_.pushOneCommand(_loc16_);
                     }
                     else
                     {
                        _loc17_ = new BaseActionForShowHurtValue(param3.uid,-param1.buffDamageList[_loc13_].damage,null,param6);
                        _loc17_.deepStart = param4;
                        _loc17_.yIndex = param5;
                        _loc18_ = new BaseActionForShowHpChangeAnimation(param3.uid,param1.buffDamageList[_loc13_].damage);
                     }
                  }
                  if(param1.buffDamageList[_loc13_].isHpChange && param1.buffDamageList[_loc13_].damage < 0)
                  {
                     _loc25_ = new RunOneByOneIndeed();
                     _loc26_ = new BaseActionForModifyPlayer(param3.uid,false,SourceManager.instance.warLayer);
                     _loc27_ = new BaseActionForModifyPlayer(param3.uid,true,SourceManager.instance.warLayer);
                     _loc21_ = new BaseActionForPlayerUnderAttack(param3.uid,param1.buffDamageList[_loc13_].damage);
                     _loc21_.deepStart = param4;
                     _loc21_.yIndex = param5;
                     _loc21_.upTarget = false;
                     _loc25_.pushOneCommand(_loc26_);
                     _loc25_.pushOneCommand(_loc21_);
                     _loc25_.pushOneCommand(_loc27_);
                     _loc19_.pushOneCommand(_loc25_);
                  }
                  _loc15_ && _loc19_.pushOneCommand(_loc15_);
                  if(param1.buffDamageList[_loc13_].isHpChange && param1.buffDamageList[_loc13_].damage != 0)
                  {
                     _loc19_.pushOneCommand(_loc17_);
                     _loc19_.pushOneCommand(_loc18_);
                     if(!param3.parent && param1.buffDamageList[_loc13_].damage > 0)
                     {
                        _loc28_ = new BaseActionForModifyPlayer(param3.uid,true,SourceManager.instance.warLayer);
                        _loc19_.pushOneCommand(_loc28_);
                     }
                  }
                  _loc14_.pushOneCommand(_loc19_);
                  _loc8_.pushOneCommand(_loc14_);
               }
               _loc13_++;
            }
         }
         if(Boolean(param1.addBuffList) && param1.addBuffList.length > 0)
         {
            _loc9_ = param1.addBuffList.length;
            _loc29_ = 0;
            while(_loc29_ < _loc9_)
            {
               _loc10_ = uint(param1.addBuffList[_loc29_]);
               if(SkillAndBuffXMLManager.indexBuffAddTime(_loc10_) == param2)
               {
                  _loc11_ = SkillAndBuffXMLManager.indexBuffAddEffectClassName(_loc10_);
                  if((Boolean(_loc11_)) && _loc11_ != "")
                  {
                     _loc12_ = uint(SkillAndBuffXMLManager.indexBuffAddPostion(_loc10_));
                     _loc30_ = new Point(0,PlayerRole.BUFF_Y_FIX);
                     if(_loc12_ != 1)
                     {
                        _loc30_.y = 0;
                     }
                     _loc31_ = new BaseActionForPlayAnimationRelateToRolePotion(param3.uid,_loc11_,_loc12_,_loc30_);
                     _loc31_.deepStart = param4;
                     _loc31_.yIndex = param5;
                     _loc8_.pushOneCommand(_loc31_);
                  }
                  _loc8_.pushOneCommand(new BaseActionForBuffModify(param3,_loc10_,true));
               }
               _loc29_++;
            }
         }
         if(Boolean(param1.imBufflist) && param1.imBufflist.length > 0)
         {
            _loc9_ = param1.imBufflist.length;
            _loc32_ = 0;
            while(_loc32_ < _loc9_)
            {
               _loc10_ = uint(param1.imBufflist[_loc32_]);
               if(SkillAndBuffXMLManager.indexBuffAddTime(_loc10_) == param2)
               {
                  _loc11_ = SkillAndBuffXMLManager.indexBuffAddEffectClassName(_loc10_);
                  if(Boolean(false) && Boolean(_loc11_) && _loc11_ != "")
                  {
                     _loc12_ = uint(SkillAndBuffXMLManager.indexBuffAddPostion(_loc10_));
                     _loc34_ = new Point(0,PlayerRole.BUFF_Y_FIX);
                     if(_loc12_ != 1)
                     {
                        _loc34_.y = 0;
                     }
                     _loc35_ = new BaseActionForPlayAnimationRelateToRolePotion(param3.uid,_loc11_,_loc12_,_loc34_);
                     _loc35_.deepStart = param4;
                     _loc35_.yIndex = param5;
                     _loc8_.pushOneCommand(_loc35_);
                  }
                  param6.y -= 10;
                  _loc33_ = new BaseActionForShowActionType(SourceManager.instance.userInfoLayer,5,param6,0);
                  _loc8_.pushOneCommand(_loc33_);
               }
               _loc32_++;
            }
         }
         if(Boolean(param1.removeBuffList) && param1.removeBuffList.length > 0)
         {
            _loc9_ = param1.removeBuffList.length;
            _loc36_ = 0;
            while(_loc36_ < _loc9_)
            {
               _loc10_ = uint(param1.removeBuffList[_loc36_]);
               if(SkillAndBuffXMLManager.indexBuffRemoveTime(_loc10_) == param2)
               {
                  _loc8_.pushOneCommand(new BaseActionForBuffModify(param3,_loc10_,false));
               }
               _loc36_++;
            }
         }
         return _loc8_;
      }
      
      public static function generateTypeAllBuffCommands(param1:AttackADT, param2:DefenseADTList, param3:uint = 3) : IAction
      {
         var _loc4_:PlayerModel = null;
         var _loc5_:uint = 0;
         var _loc8_:RunOneByOneIndeed = null;
         var _loc11_:RunInOneTime = null;
         var _loc12_:uint = 0;
         var _loc13_:int = 0;
         var _loc14_:uint = 0;
         var _loc15_:Boolean = false;
         var _loc16_:RunOneByOneIndeed = null;
         var _loc17_:BaseActionForShowMulityAttackTotalDamageAnimation = null;
         var _loc6_:uint = 0;
         var _loc7_:RunInOneTime = new RunInOneTime();
         _loc4_ = PlayerListModel.instance.indexPlayer(param1.actorID);
         if((Boolean(_loc4_)) && param1.buffInfo.hasBuffInfo)
         {
            _loc5_ = uint(_loc4_.postion.yIndex);
            _loc6_ = uint(PlayerListModel.instance.getPlayerLineMaxDeep(_loc4_.postion.yIndex));
            _loc8_ = BuffParse.getBuffCommand(param1.buffInfo,param3,_loc4_.playerUI,_loc6_,_loc5_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
            if((Boolean(_loc8_)) && _loc8_.actionNumer > 0)
            {
               _loc7_.pushOneCommand(_loc8_);
            }
         }
         var _loc9_:RunInOneTimeForIgnoreableActions = new RunInOneTimeForIgnoreableActions();
         var _loc10_:Vector.<DefenseADT> = param2.list;
         if(_loc10_)
         {
            _loc12_ = _loc10_.length;
            _loc13_ = 0;
            _loc14_ = 0;
            while(_loc14_ < _loc12_)
            {
               _loc13_ += _loc10_[_loc14_].totalHurt;
               if(Boolean(_loc10_[_loc14_].buffInfo) && _loc10_[_loc14_].buffInfo.hasBuffInfo)
               {
                  _loc4_ = PlayerListModel.instance.indexPlayer(_loc10_[_loc14_].uid);
                  if(_loc4_)
                  {
                     _loc5_ = uint(_loc4_.postion.yIndex);
                     _loc6_ = uint(PlayerListModel.instance.getPlayerLineMaxDeep(_loc4_.postion.yIndex));
                     _loc16_ = BuffParse.getBuffCommand(_loc10_[_loc14_].buffInfo,param3,_loc4_.playerUI,_loc6_,_loc5_,_loc4_.playerUI.currentPosition,_loc4_.postion.needFlop);
                     if((Boolean(_loc16_)) && _loc16_.actionNumer > 0)
                     {
                        _loc7_.pushOneCommand(_loc16_);
                     }
                  }
               }
               _loc14_++;
            }
            _loc15_ = false;
            if(param1.skillID > 0)
            {
               if(SkillAndBuffXMLManager.indexRageSkillType(param1.skillID) == 1)
               {
                  _loc15_ = true;
               }
            }
            if(_loc13_ > 0 && param3 == 3 && _loc15_)
            {
               _loc17_ = new BaseActionForShowMulityAttackTotalDamageAnimation(_loc13_,param1.actorID);
               _loc9_.pushOneCommand(_loc17_);
            }
            if(Boolean(_loc9_) && _loc9_.actionNumer > 0)
            {
               _loc7_.pushOneCommand(_loc9_);
            }
         }
         return _loc7_;
      }
   }
}

