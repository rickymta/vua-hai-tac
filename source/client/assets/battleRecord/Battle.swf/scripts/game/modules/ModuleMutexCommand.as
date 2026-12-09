package game.modules
{
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleCompatibleName;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleOpenParams;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ModuleMutexCommand extends SimpleCommand
   {
      
      private var _allWindowName:Array = [];
      
      private var _compatibleName:Array = ModuleCompatibleName.getCompatibleName();
      
      public function ModuleMutexCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._allWindowName = PopUpCenter.getAllWindowName();
         var _loc2_:int = int(this._allWindowName.length);
         var _loc3_:ModuleOpenParams = param1.getBody() as ModuleOpenParams;
         var _loc4_:Boolean = _loc3_.isWindow;
         var _loc5_:String = _loc3_.moduleName;
         this.handlerMutex(this._allWindowName,_loc5_,_loc4_);
      }
      
      private function handlerMutex(param1:Array, param2:String, param3:Boolean) : void
      {
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc4_:int = int(this._compatibleName.length);
         var _loc5_:Array = [param2,ModuleName.COPY_HOOKON_ATTACK,ModuleName.COPY_EliteChooseCopyWindow,ModuleName.module_mopup_attack_Team,"GoldCompeteWindow",ModuleName.CARDFORMATION];
         if(param2 != ModuleName.module_CopyLegionChoose && param2 != ModuleName.module_ActivityTeamChooserWindow && param2 != ModuleName.TEAM_CHALLENGE_CHOOSE_COPY_MODULE && param2 != ModuleName.BLOODY_BATTLE_PREPARE_TEAM_MODULE && param2 != ModuleName.ATTACK_ON_GENERALS_TEAM_MODULE)
         {
            _loc5_.push(ModuleName.module_Team);
            _loc5_.push(ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE);
         }
         if(param1.length != 0 && param1 != null && param3)
         {
            for each(_loc6_ in this._compatibleName)
            {
               if(_loc6_.indexOf(param2) != -1)
               {
                  _loc7_ = _loc6_.indexOf(param2);
                  _loc8_ = _loc7_ == 0 ? _loc6_[1] : _loc6_[0];
                  if(param1.indexOf(_loc8_) != -1)
                  {
                     _loc5_.push(_loc8_);
                  }
               }
            }
            this.closeWinList(_loc5_,param1);
         }
      }
      
      private function closeWinList(param1:Array, param2:Array) : void
      {
         var _loc3_:String = null;
         for each(_loc3_ in param2)
         {
            if(param1.indexOf(_loc3_) == -1)
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(_loc3_,ModuleParams.act_Close));
            }
         }
      }
   }
}

