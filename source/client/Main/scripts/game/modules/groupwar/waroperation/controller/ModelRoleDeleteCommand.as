package game.modules.groupwar.waroperation.controller
{
   import game.data.MainData;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.model.vo.RoleVO;
   import game.modules.groupwar.waroperation.view.WarOperationMediator;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.TextStyle;
   
   public class ModelRoleDeleteCommand extends SimpleCommand implements ICommand
   {
      
      private var _oComp:WarOperationComp;
      
      private var _roleLayer:UISprite;
      
      public function ModelRoleDeleteCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._oComp = (facade.retrieveMediator(WarOperationMediator.NAME) as WarOperationMediator).comp;
         this._roleLayer = this._oComp.roleLayer;
         var _loc2_:Array = param1.getBody() as Array;
         switch(_loc2_[0])
         {
            case 0:
               this._deleteRoleBatch(_loc2_[1],0);
               break;
            case 1:
               this._deleteRoleBatch(_loc2_[1],1);
               break;
            case 2:
               this._deleteRole(_loc2_[1][0],2);
               this._changeWin(_loc2_[1][1],_loc2_[1][2]);
         }
      }
      
      private function _deleteRoleBatch(param1:Array, param2:int) : void
      {
         var _loc3_:* = 0;
         _loc3_ = int(param1.length - 1);
         while(_loc3_ > -1)
         {
            this._deleteRole(TextStyle.CHAR_UNDERLINE + param1[_loc3_].type + TextStyle.CHAR_UNDERLINE + param1[_loc3_].id,param2);
            _loc3_--;
         }
      }
      
      private function _deleteRole(param1:String, param2:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         var _loc5_:RoleVO = null;
         if(this._dataProxy.fightVO.roleAll[param1])
         {
            _loc5_ = this._dataProxy.fightVO.roleAll[param1];
            if(MainData.getInstance().userData.uid == (this._dataProxy.fightVO.roleAll[param1] as RoleVO).id)
            {
               _loc4_ = true;
               sendNotification(NoticeConst.GROUP_WAR_MY_STATE,[2,Globalization.getString(GL.JOIN_CD_TIP),0]);
            }
            switch(param2)
            {
               case 0:
                  sendNotification(NoticeConst.GROUP_WAR_RESOURCE,_loc4_);
                  break;
               case 1:
                  break;
               case 2:
                  if(_loc5_.isAttack)
                  {
                     _loc3_ = this._dataProxy.textureNameVO.flyLeft;
                  }
                  else
                  {
                     _loc3_ = this._dataProxy.textureNameVO.flyRight;
                  }
            }
            this._oComp.removeRole(param1,_loc4_,this._dataProxy.textureNameVO.hit1,_loc3_);
            if(_loc4_)
            {
               this._dataProxy.fightVO.outState = false;
            }
            _loc5_ = null;
            this._dataProxy.fightVO.roleAll[param1] = null;
            delete this._dataProxy.fightVO.roleAll[param1];
         }
      }
      
      private function _changeWin(param1:String, param2:int) : void
      {
         var _loc3_:RoleVO = null;
         var _loc4_:Object = null;
         if(this._dataProxy.fightVO.roleAll[param1])
         {
            _loc3_ = this._dataProxy.fightVO.roleAll[param1];
            _loc4_ = _loc3_.nameColor;
            _loc3_.nameColor = this._dataProxy.winStreakNameColor(param2);
            if(_loc4_ != null && _loc4_ != _loc3_.nameColor)
            {
               this._oComp.changeNameColor(param1,_loc3_.nameColor);
            }
         }
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

