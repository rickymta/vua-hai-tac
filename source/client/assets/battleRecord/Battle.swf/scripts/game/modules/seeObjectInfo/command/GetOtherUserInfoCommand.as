package game.modules.seeObjectInfo.command
{
   import game.modules.seeObjectInfo.otherData.OtherFormationData;
   import game.modules.seeObjectInfo.otherData.OtherMainData;
   import game.modules.seeObjectInfo.otherData.OtherManlyData;
   import game.modules.seeObjectInfo.otherData.OtherSeaSoulData;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class GetOtherUserInfoCommand extends SimpleCommand
   {
      
      private var _otherData:OtherObjectData;
      
      public function GetOtherUserInfoCommand()
      {
         super();
         this._otherData = new OtherObjectData();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc4_:ModuleParams = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(PopUpCenter.containsWin(ModuleName.module_SeeUserInfo))
         {
            _loc4_ = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Close);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         }
         _loc2_ = param1.getBody() as Array;
         var _loc3_:int = int(_loc2_[0]);
         switch(param1.getName())
         {
            case NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID:
               _loc5_ = _loc2_[1];
               if(!UserBaseInfoGroup.instance.getUNameByUID(_loc3_))
               {
                  UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_,_loc5_);
               }
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GET_OTHERUSERRECTHEROES,this.getOtherUserHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_GET_OTHERUSERRECTHEROES,new SocketCallback(NetConst.RE_USER_GET_OTHERUSERRECTHEROES,[_loc3_]),_loc3_);
               break;
            case NoticeConst.CS_USER_SERVERUSER_DETAILINFOBYYID:
               _loc6_ = _loc2_[1];
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GETUSERINFOFROMCACHE,this.getOtherServerUserHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_GETUSERINFOFROMCACHE,new SocketCallback(NetConst.RE_USER_GETUSERINFOFROMCACHE,[_loc3_]),_loc6_,_loc3_);
         }
      }
      
      private function getOtherServerUserHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:OtherHeroesGroupData = null;
         var _loc5_:ModuleParams = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_GETUSERINFOFROMCACHE,this.getOtherServerUserHandler);
         if(param1.data is Array && param1.data.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.49"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = param1.data;
            _loc3_["uid"] = _loc2_;
            OtherMainData.getInstance().otherSeaSoulData = new OtherSeaSoulData();
            OtherMainData.getInstance().otherSeaSoulData.initSeaSoulData(_loc3_.seasoul.curPalaceBigs,_loc3_.seasoul.finishedPalaces);
            OtherMainData.getInstance().otherDecorationData = new OtherDecorationData();
            OtherMainData.getInstance().otherDecorationData.initData(_loc3_.horsedecoration,_loc3_.horsedecoration_refresh);
            OtherMainData.getInstance().otherFormationData = new OtherFormationData();
            OtherMainData.getInstance().otherFormationData.curFormationId = _loc3_.cur_formation;
            OtherMainData.getInstance().otherFormationData.initData(_loc3_.formation);
            OtherMainData.getInstance().otherManlyData = new OtherManlyData();
            OtherMainData.getInstance().otherManlyData.manlyLv = int(_loc3_.master_haki_id);
            _loc4_ = new OtherHeroesGroupData();
            _loc4_.setData(_loc3_["recruit_heroes"],_loc3_.uname,_loc3_.master_htid,_loc3_.transferNum,_loc3_.talent_ast_id,_loc3_.imageDress,_loc3_.master_haki_id);
            this._otherData.setUserHeroesData(_loc4_);
            _loc3_["recruit_heroes"] = null;
            _loc3_.hasDress = _loc4_.hasDress;
            _loc3_.dressList = _loc4_.dressList;
            this._otherData.setUserBaseData(_loc3_);
            _loc5_ = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,this._otherData);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
         }
      }
      
      private function getOtherUserHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:OtherHeroesGroupData = null;
         var _loc5_:ModuleParams = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_GET_OTHERUSERRECTHEROES,this.getOtherUserHandler);
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = param1.data;
            _loc3_["uid"] = _loc2_;
            OtherMainData.getInstance().otherSeaSoulData = new OtherSeaSoulData();
            OtherMainData.getInstance().otherSeaSoulData.initSeaSoulData(_loc3_.seasoul.curPalaceBigs,_loc3_.seasoul.finishedPalaces);
            OtherMainData.getInstance().otherDecorationData = new OtherDecorationData();
            OtherMainData.getInstance().otherDecorationData.initData(_loc3_.horsedecoration,_loc3_.horsedecoration_refresh);
            OtherMainData.getInstance().otherFormationData = new OtherFormationData();
            OtherMainData.getInstance().otherFormationData.curFormationId = _loc3_.cur_formation;
            OtherMainData.getInstance().otherFormationData.initData(_loc3_.formation);
            OtherMainData.getInstance().otherManlyData = new OtherManlyData();
            OtherMainData.getInstance().otherManlyData.manlyLv = int(_loc3_.master_haki_id);
            _loc4_ = new OtherHeroesGroupData();
            _loc4_.setData(_loc3_["recruit_heroes"],_loc3_.uname,_loc3_.master_htid,_loc3_.transferNum,_loc3_.talent_ast_id,_loc3_.imageDress,_loc3_.master_haki_id);
            this._otherData.setUserHeroesData(_loc4_);
            _loc3_["recruit_heroes"] = null;
            _loc3_.hasDress = _loc4_.hasDress;
            _loc3_.dressList = _loc4_.dressList;
            this._otherData.setUserBaseData(_loc3_);
            _loc5_ = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,this._otherData);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
         }
      }
      
      public function getHeroesInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SAILBOATBYID,this.getHeroesInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SAILBOATBYID,new SocketCallback(NetConst.RE_SAILBOATBYID,[param1]),param1);
      }
      
      private function getHeroesInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ModuleParams = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SAILBOATBYID,this.getHeroesInfoHandler);
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,this._otherData);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
         }
      }
      
      public function getBoatInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SAILBOATBYID,this.getOtherBoatHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SAILBOATBYID,new SocketCallback(NetConst.RE_SAILBOATBYID,[param1]),param1);
      }
      
      private function getOtherBoatHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:OtherBoatData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SAILBOATBYID,this.getOtherBoatHandler);
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = new OtherBoatData();
            _loc3_.setData(param1.data);
            this._otherData.setUserBoatData(_loc3_);
         }
      }
   }
}

import game.modules.seeObjectInfo.command.OtherBoatData;
import game.modules.seeObjectInfo.command.OtherHeroesGroupData;

class OtherObjectData
{
   
   private var _userBaseData:Object;
   
   private var _userBoatData:OtherBoatData;
   
   private var _userHeros:OtherHeroesGroupData;
   
   public function OtherObjectData()
   {
      super();
   }
   
   public function setUserBaseData(param1:Object) : void
   {
      this._userBaseData = param1;
   }
   
   public function setUserBoatData(param1:OtherBoatData) : void
   {
      this._userBoatData = param1;
   }
   
   public function setUserHeroesData(param1:OtherHeroesGroupData) : void
   {
      this._userHeros = param1;
   }
   
   public function get userBaseData() : Object
   {
      return this._userBaseData;
   }
   
   public function get userBoatData() : OtherBoatData
   {
      return this._userBoatData;
   }
   
   public function get userHeros() : Object
   {
      return this._userHeros;
   }
}
