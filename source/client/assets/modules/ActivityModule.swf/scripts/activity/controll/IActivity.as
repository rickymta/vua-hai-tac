package activity.controll
{
   public interface IActivity
   {
      
      function get isShowBtn() : Boolean;
      
      function showBtns() : void;
      
      function updateJoinBtnStatus(param1:Boolean) : void;
      
      function removeBtns() : void;
      
      function get diffX() : int;
   }
}

