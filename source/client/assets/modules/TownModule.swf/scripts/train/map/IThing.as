package train.map
{
   public interface IThing
   {
      
      function hoverTest() : Boolean;
      
      function mouseOverHandler() : void;
      
      function mouseOutHandler() : void;
      
      function mouseClickHandler() : void;
      
      function get allowHide() : Boolean;
      
      function get x() : Number;
      
      function get y() : Number;
      
      function set inView(param1:Boolean) : void;
      
      function get inView() : Boolean;
      
      function dispose() : void;
   }
}

