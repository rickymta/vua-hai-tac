package control
{
   import control.IInterface.IWarAction;
   import control.IInterface.IWarActionRuner;
   import control.animation.ADT.AttackADT;
   import control.animation.ADT.BuffADT;
   import control.animation.ADT.DefenseADT;
   import control.animation.ADT.DefenseADTList;
   import control.animationControler.RunWarActionsInOneTime;
   import control.animationControler.RunWarActionsOneByOne;
   import control.animationControler.RunWarActionsOneByOneStrict;
   import control.baseAction.WarActionAnimationForRole;
   import control.baseAction.WarActionForAnimationRelateToRole;
   import control.baseAction.WarActionForChangeRoleData;
   import control.baseAction.WarActionForModifyRoleUI;
   import control.baseAction.WarActionForShowHurtValue;
   import control.baseAction.WarActionFroModufyRoleBuff;
   import display.RoleModelOfTW;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import manager.SourceManagerOfTW;
   import modelOfTW.RoleIndexer;
   
   public class WarActionFactory extends EventDispatcher
   {
      
      private static var _instance:WarActionFactory;
      
      public function WarActionFactory()
      {
         super();
      }
      
      public static function getOnePlayerBuffCommand(param1:BuffADT, param2:RoleModelOfTW) : IWarActionRuner
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:WarActionFroModufyRoleBuff = null;
         var _loc7_:WarActionForChangeRoleData = null;
         var _loc8_:uint = 0;
         var _loc9_:WarActionForShowHurtValue = null;
         var _loc10_:uint = 0;
         var _loc11_:uint = 0;
         var _loc3_:RunWarActionsOneByOneStrict = new RunWarActionsOneByOneStrict();
         if(Boolean(param1.buffDamageList) && param1.buffDamageList.length > 0)
         {
            _loc4_ = param1.buffDamageList.length;
            _loc7_ = new WarActionForChangeRoleData();
            _loc8_ = 0;
            while(_loc8_ < _loc4_)
            {
               _loc5_ = param1.buffDamageList[_loc8_].id;
               _loc7_.model = param2;
               if(param1.buffDamageList[_loc8_].isRageChange && param1.buffDamageList[_loc8_].damage != 0)
               {
                  _loc7_.rageChange = param1.buffDamageList[_loc8_].damage;
                  _loc3_.pushOneCommand(_loc7_);
               }
               else if(param1.buffDamageList[_loc8_].isHpChange && param1.buffDamageList[_loc8_].damage != 0)
               {
                  _loc9_ = new WarActionForShowHurtValue();
                  _loc9_.hpChange = -param1.buffDamageList[_loc8_].damage;
                  _loc9_.model = param2;
                  _loc9_.postion = new Point(param2.ui.x,param2.ui.y - param2.ui.height * 0.8);
                  _loc7_.hpChange = -param1.buffDamageList[_loc8_].damage;
                  _loc3_.pushOneCommand(_loc7_);
                  _loc3_.pushOneCommand(_loc9_);
               }
               _loc8_++;
            }
         }
         if(Boolean(param1.addBuffList) && param1.addBuffList.length > 0)
         {
            _loc4_ = param1.addBuffList.length;
            _loc10_ = 0;
            while(_loc10_ < _loc4_)
            {
               _loc5_ = uint(param1.addBuffList[_loc10_]);
               _loc6_ = new WarActionFroModufyRoleBuff();
               _loc6_.model = param2;
               _loc6_.buffid = _loc5_;
               _loc6_.isAdd = true;
               _loc3_.pushOneCommand(_loc6_);
               _loc10_++;
            }
         }
         if(Boolean(param1.removeBuffList) && param1.removeBuffList.length > 0)
         {
            _loc4_ = param1.removeBuffList.length;
            _loc11_ = 0;
            while(_loc11_ < _loc4_)
            {
               _loc5_ = uint(param1.removeBuffList[_loc11_]);
               _loc6_ = new WarActionFroModufyRoleBuff();
               _loc6_.model = param2;
               _loc6_.buffid = _loc5_;
               _loc6_.isAdd = false;
               _loc3_.pushOneCommand(_loc6_);
               _loc11_++;
            }
         }
         return _loc3_;
      }
      
      public static function generateBuffCommand(param1:AttackADT, param2:DefenseADTList, param3:RoleIndexer) : IWarActionRuner
      {
         var _loc4_:uint = 0;
         var _loc8_:RunWarActionsInOneTime = null;
         var _loc9_:IWarActionRuner = null;
         var _loc10_:uint = 0;
         var _loc11_:uint = 0;
         var _loc12_:RoleModelOfTW = null;
         var _loc13_:IWarAction = null;
         var _loc5_:uint = 0;
         var _loc6_:IWarActionRuner = new RunWarActionsInOneTime();
         if(param1.buffInfo.hasBuffInfo)
         {
            _loc9_ = getOnePlayerBuffCommand(param1.buffInfo,param3.indexRoleByid(param1.actorID));
            _loc6_.pushOneCommand(_loc9_);
         }
         var _loc7_:Vector.<DefenseADT> = param2.list;
         if(_loc7_)
         {
            _loc10_ = _loc7_.length;
            _loc11_ = 0;
            while(_loc11_ < _loc10_)
            {
               _loc12_ = param3.indexRoleByid(_loc7_[_loc11_].uid);
               if(Boolean(_loc7_[_loc11_].buffInfo) && _loc7_[_loc11_].buffInfo.hasBuffInfo)
               {
                  _loc13_ = getOnePlayerBuffCommand(_loc7_[_loc11_].buffInfo,_loc12_);
                  _loc6_.pushOneCommand(_loc13_);
               }
               _loc11_++;
            }
         }
         return _loc6_;
      }
      
      public static function get instance() : WarActionFactory
      {
         if(!_instance)
         {
            _instance = new WarActionFactory();
         }
         return _instance;
      }
      
      public function getUnderAttackActions(param1:DefenseADTList, param2:RoleIndexer) : IWarActionRuner
      {
         var _loc4_:IWarActionRuner = null;
         var _loc5_:RoleModelOfTW = null;
         var _loc6_:WarActionAnimationForRole = null;
         var _loc7_:WarActionForAnimationRelateToRole = null;
         var _loc8_:RunWarActionsInOneTime = null;
         var _loc9_:WarActionForModifyRoleUI = null;
         var _loc10_:WarActionForModifyRoleUI = null;
         var _loc11_:WarActionForShowHurtValue = null;
         var _loc12_:WarActionForChangeRoleData = null;
         var _loc15_:RunWarActionsOneByOne = null;
         var _loc3_:Vector.<DefenseADT> = param1.beAttackList;
         _loc4_ = new RunWarActionsInOneTime();
         var _loc13_:uint = _loc3_.length;
         var _loc14_:int = 0;
         while(_loc14_ < _loc13_)
         {
            _loc15_ = new RunWarActionsOneByOne();
            _loc5_ = param2.indexRoleByid(_loc3_[_loc14_].uid);
            _loc9_ = new WarActionForModifyRoleUI();
            _loc9_.rolemodel = _loc5_;
            _loc9_.addToStage = false;
            _loc9_.layer = SourceManagerOfTW.instance.warlayer;
            _loc6_ = new WarActionAnimationForRole();
            _loc6_.actionType = "beAttack";
            _loc6_.rolemodel = _loc5_;
            _loc6_.layer = SourceManagerOfTW.instance.warlayer;
            _loc7_ = new WarActionForAnimationRelateToRole();
            _loc7_.animationName = "heffect_3";
            _loc7_.rolemodel = _loc5_;
            _loc7_.layer = SourceManagerOfTW.instance.warlayer;
            _loc8_ = new RunWarActionsInOneTime();
            _loc8_.pushOneCommand(_loc6_);
            _loc8_.pushOneCommand(_loc7_);
            _loc8_.watcher = _loc6_ as IEventDispatcher;
            _loc10_ = new WarActionForModifyRoleUI();
            _loc10_.rolemodel = _loc5_;
            _loc10_.layer = SourceManagerOfTW.instance.warlayer;
            _loc10_.addToStage = true;
            if(_loc3_[_loc14_].haveSkillDamageInfo)
            {
               _loc11_ = new WarActionForShowHurtValue();
               _loc11_.hpChange = _loc3_[_loc14_].totalHurt;
               _loc11_.postion = new Point(_loc5_.ui.x,_loc5_.ui.y - _loc5_.ui.height * 0.8);
               _loc11_.model = _loc5_;
               _loc8_.pushOneCommand(_loc11_);
            }
            _loc12_ = new WarActionForChangeRoleData();
            _loc12_.hpChange = _loc3_[_loc14_].totalHurt;
            _loc12_.model = _loc5_;
            _loc12_.rageChange = _loc3_[_loc14_].rage;
            _loc8_.pushOneCommand(_loc12_);
            _loc15_.pushOneCommand(_loc9_);
            _loc15_.pushOneCommand(_loc8_);
            _loc15_.pushOneCommand(_loc10_);
            _loc4_.pushOneCommand(_loc15_);
            _loc14_++;
         }
         return _loc4_;
      }
      
      public function getAnimationRunner(param1:AttackADT, param2:DefenseADTList, param3:RoleIndexer) : IWarActionRuner
      {
         var _loc4_:RunWarActionsOneByOne = null;
         var _loc10_:IWarActionRuner = null;
         var _loc11_:uint = 0;
         var _loc12_:RunWarActionsOneByOne = null;
         var _loc13_:uint = 0;
         var _loc5_:RoleModelOfTW = param3.indexRoleByid(param1.actorID);
         var _loc6_:WarActionForModifyRoleUI = new WarActionForModifyRoleUI();
         _loc6_.rolemodel = _loc5_;
         _loc6_.addToStage = false;
         _loc6_.layer = SourceManagerOfTW.instance.warlayer;
         var _loc7_:WarActionAnimationForRole = new WarActionAnimationForRole();
         _loc7_.actionType = "attacks";
         _loc7_.rolemodel = _loc5_;
         _loc7_.layer = SourceManagerOfTW.instance.warlayer;
         var _loc8_:WarActionForModifyRoleUI = new WarActionForModifyRoleUI();
         _loc8_.rolemodel = _loc5_;
         _loc8_.layer = SourceManagerOfTW.instance.warlayer;
         _loc8_.addToStage = true;
         var _loc9_:RunWarActionsOneByOne = new RunWarActionsOneByOne();
         if(!param2.hasComplexSkill && Boolean(param1))
         {
            _loc4_ = new RunWarActionsOneByOne();
            _loc10_ = this.getUnderAttackActions(param2,param3);
            _loc9_.pushOneCommand(_loc6_);
            _loc9_.pushOneCommand(_loc7_);
            _loc9_.pushOneCommand(_loc8_);
            _loc9_.pushOneCommand(generateBuffCommand(param1,param2,param3));
            _loc9_.pushOneCommand(_loc10_);
            _loc4_.pushOneCommand(_loc9_);
         }
         else
         {
            _loc11_ = param2.subDenfseCommand.length;
            _loc4_ = new RunWarActionsOneByOne();
            _loc4_.pushOneCommand(_loc6_);
            _loc4_.pushOneCommand(_loc7_);
            _loc4_.pushOneCommand(_loc8_);
            _loc4_.pushOneCommand(generateBuffCommand(param1,param2,param3));
            _loc10_ = this.getUnderAttackActions(param2,param3);
            _loc4_.pushOneCommand(_loc10_);
            _loc12_ = new RunWarActionsOneByOne();
            _loc13_ = 0;
            while(_loc13_ < _loc11_)
            {
               _loc12_.pushOneCommand(this.getUnderAttackActions(param2.subDenfseCommand[_loc13_],param3));
               _loc13_++;
            }
            _loc4_.pushOneCommand(_loc12_);
         }
         return _loc4_;
      }
   }
}

