package game.modules.groupwar.warinfo.model
{
   import game.data.MainData;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.warinfo.model.vo.InfoVO;
   import game.modules.groupwar.warinfo.model.vo.NoteVO;
   import game.modules.groupwar.warinfo.model.vo.UserVO;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "game.modules.groupwar.warinfo.model.DataProxy";
      
      private var _userVO:UserVO;
      
      private var _infoVO:InfoVO;
      
      private var _noteVO:NoteVO;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._userVO = new UserVO();
         this._infoVO = new InfoVO();
         this._infoVO.joinCD = new Vector.<Number>(2,true);
         this._infoVO.readyJoinCD = new Vector.<Number>(2,true);
         this._infoVO.startCD = new Vector.<Number>(2,true);
         this._infoVO.endCD = new Vector.<Number>(2,true);
         this._infoVO.encourageCD = new Vector.<Number>(2,true);
      }
      
      public function updateRelevantData(param1:Object, param2:Boolean) : void
      {
         var _loc3_:String = "";
         if(param1.honour != null)
         {
            if(param1.honour > 0)
            {
               _loc3_ += "<font color=\'#F77105\'>" + Globalization.getString(GL.HONOUR) + ": +" + param1.honour + "</font> ";
            }
            this._userVO.honour += Number(param1.honour);
         }
         if(param1.score != null)
         {
            if(param1.score > 0)
            {
               _loc3_ += Globalization.getString(GL.POINTS) + ": +" + param1.score + " ";
            }
            else if(param1.score < 0)
            {
               _loc3_ += "<font color=\'#F13F53\'>" + Globalization.getString(GL.POINTS) + ": " + param1.score + "</font> ";
            }
            this._userVO.score += Number(param1.score);
         }
         if(param1.gold != null)
         {
            if(param1.gold > 0)
            {
               _loc3_ += Globalization.getString(GL.GOLD) + ": +" + param1.gold + " ";
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + Number(param1.gold);
         }
         if(param1.belly != null)
         {
            if(param1.belly > 0)
            {
               _loc3_ += Globalization.getString(GL.BELLY) + ": +" + param1.belly + " ";
            }
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + Number(param1.belly);
         }
         if(param1.experience != null)
         {
            if(param1.experience > 0)
            {
               _loc3_ += Globalization.getString(GL.EXPERIECE) + ": +" + param1.experience + " ";
            }
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + Number(param1.experience);
         }
         if(param1.execution != null)
         {
            if(param1.execution > 0)
            {
               _loc3_ += Globalization.getString(GL.EXECUTION) + ": +" + param1.execution + " ";
            }
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + Number(param1.execution);
         }
         if(param1.prestige != null)
         {
            if(param1.prestige > 0)
            {
               _loc3_ += Globalization.getString(GL.PRESTIGE) + ": +" + param1.prestige + " ";
            }
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + Number(param1.prestige);
         }
         if(param2)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_16px_bold,
               "runTime":0.5,
               "delay":3,
               "queue":true,
               "offsetY":-5
            });
         }
      }
      
      public function get userVO() : UserVO
      {
         return this._userVO;
      }
      
      public function get infoVO() : InfoVO
      {
         return this._infoVO;
      }
      
      public function get noteVO() : NoteVO
      {
         return this._noteVO;
      }
      
      public function set noteVO(param1:NoteVO) : void
      {
         this._noteVO = param1;
      }
   }
}

